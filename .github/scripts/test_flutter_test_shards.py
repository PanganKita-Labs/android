"""Regression tests for Flutter suite selection and coverage handoff."""

import json
import os
import subprocess
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from flutter_test_shards import combine, discover_tests, run_shard, select_shard


class FlutterTestShardsTests(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.addCleanup(os.chdir, Path.cwd())
        os.chdir(temp.name)
        self.large = "test/nested folder/é [1] #demo_test.dart"
        self.first = "test/a_test.dart"
        self.last = "test/z_test.dart"
        Path(self.large).parent.mkdir(parents=True)
        self.files = [self.large, self.first, self.last]
        for path, size in zip(self.files, (8, 3, 3)):
            Path(path).write_bytes(b"x" * size)
        inventory = Path("inventory.json")
        inventory.write_text(json.dumps({name: ["case"] for name in self.files}))
        for module in ("flutter_results", "flutter_test_shards"):
            fixture = patch(f"{module}.INVENTORY", inventory)
            fixture.start()
            self.addCleanup(fixture.stop)

    def test_discovers_only_test_suites_and_splits_by_size_then_path(self):
        for other in ("test/helper.dart", "test/not_test.dart.bak", "outside_test.dart"):
            Path(other).touch()
        self.assertCountEqual(discover_tests(), self.files)
        for files in (self.files, self.files[::-1]):
            self.assertEqual(select_shard(files, 1, 2), [self.large, self.last])
            self.assertEqual(select_shard(files, 2, 2), [self.first])

    def test_filename_that_flutter_would_parse_as_a_selector_fails(self):
        entries = [("test", [], ["a?name=one_test.dart"])]
        with patch("os.walk", return_value=entries), patch.object(Path, "is_file", return_value=True):
            with self.assertRaisesRegex(ValueError, "Ambiguous"):
                discover_tests()

    def test_invalid_or_empty_shards_fail(self):
        for index, count in ((0, 2), (3, 2), (1, 0), (1, 4)):
            with self.subTest(index=index, count=count), self.assertRaises(ValueError):
                select_shard(self.files, index, count)
        for path in self.files:
            Path(path).unlink()
        with self.assertRaises(ValueError):
            discover_tests()

    @patch("flutter_test_shards.subprocess.run")
    def test_flutter_failure_is_propagated_without_retry(self, run):
        run.side_effect = subprocess.CalledProcessError(42, "flutter")
        with self.assertRaises(subprocess.CalledProcessError) as failed:
            run_shard(1, 2)
        self.assertEqual(failed.exception.returncode, 42)
        run.assert_called_once()
        self.assertTrue(run.call_args.kwargs["check"])
        self.assertFalse(Path("coverage/flutter-coverage-1/suites.json").exists())

    def write_events(self, index, loaded, success=True):
        events = [{"type": "start"}]
        for i, name in enumerate(loaded):
            events.extend([
                {"type": "suite", "suite": {"id": i, "path": str(Path(name).absolute())}},
                {"type": "testStart", "test": {"id": i, "suiteID": i, "name": "case"}},
                {"type": "testDone", "testID": i, "result": "success",
                 "skipped": False, "hidden": False},
            ])
        events.append({"type": "allSuites", "count": len(loaded)})
        if success is not None:
            events.append({"type": "done", "success": success})
        folder = Path(f"coverage/flutter-coverage-{index}")
        folder.mkdir(parents=True, exist_ok=True)
        (folder / "lcov.info").write_bytes(b"fixture")
        Path(f"coverage/shard-{index}.jsonl").write_text(
            "\n".join(map(json.dumps, events)), encoding="utf-8"
        )

    @patch("flutter_test_shards.subprocess.run")
    def test_incomplete_or_unsuccessful_report_fails(self, _):
        for success in (None, False):
            with self.subTest(success=success):
                self.write_events(1, [self.large, self.last], success)
                with self.assertRaisesRegex(ValueError, "successful test run"):
                    run_shard(1, 2)

    @patch("flutter_test_shards.subprocess.run")
    def test_successful_exit_cannot_hide_wrong_or_repeated_suites(self, _):
        for loaded in ([self.large], [self.large, self.first], [self.last, self.last]):
            with self.subTest(loaded=loaded):
                self.write_events(1, loaded)
                with self.assertRaises(ValueError):
                    run_shard(1, 2)
                self.assertFalse(Path("coverage/flutter-coverage-1/suites.json").exists())

    @patch("flutter_test_shards.merge_coverage")
    @patch("flutter_test_shards.subprocess.run")
    def test_merge_requires_every_discovered_suite_exactly_once(self, run, merge):
        root = Path("coverage")
        self.write_events(1, [self.last, self.large])
        run_shard(1, 2)
        self.assertEqual(
            run.call_args.args[0][1:],
            [
                "test", "--no-pub", "--coverage",
                "--coverage-path=coverage/flutter-coverage-1/lcov.info",
                "--file-reporter=json:coverage/shard-1.jsonl",
                self.large, self.last,
            ],
        )
        with self.assertRaises(ValueError):
            combine(root)
        self.write_events(2, [self.first])
        run_shard(2, 2)
        second = root / "flutter-coverage-2" / "suites.json"
        original = second.read_text(encoding="utf-8")
        for invalid in ([self.first, self.large], [], {self.first: True}):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                second.write_text(json.dumps(invalid), encoding="utf-8")
                combine(root)
        merge.assert_not_called()
        second.write_text(original, encoding="utf-8")
        combine(root)
        merge.assert_called_once_with(
            [root / f"flutter-coverage-{i}/lcov.info" for i in (1, 2)], root / "lcov.info"
        )

    @patch("flutter_test_shards.subprocess.run")
    def test_exact_identities_and_complete_events_are_mandatory(self, _):
        self.write_events(1, [self.large, self.last])
        path = Path("coverage/shard-1.jsonl")
        original = path.read_text(encoding="utf-8").splitlines()
        for index, invalid in (
            (0, None),
            (0, original[0] + "\n" + original[0]),
            (1, '{"type":"error"}\n' + original[1]),
            (1, '{"type":"done","success":true}\n' + original[1]),
            (len(original) - 2, None),
            (len(original) - 2, '{"type":"allSuites","count":1}'),
            (len(original) - 2, '{"type":"allSuites","count":2.0}'),
            (len(original) - 2, original[-2] + "\n" + original[-2]),
            (1, original[1] + "\n" + original[1]),
            (4, original[4].replace('"id": 1', '"id": 0')),
            (5, original[5].replace('"id": 1', '"id": 0')),
            (2, original[2].replace("case", "wrong")),
            (3, original[3].replace('"skipped": false', '"skipped": true')),
            (3, original[3].replace("success", "failure")),
            (3, original[3].replace('"hidden": false', '"hidden": true')),
            (3, original[3] + "\n" + original[3]),
            (3, None),
        ):
            changed = original.copy()
            changed[index:index + 1] = [invalid] if invalid else []
            path.write_text("\n".join(changed), encoding="utf-8")
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                run_shard(1, 2)

    @patch("flutter_test_shards.subprocess.run")
    def test_interleaved_suites_can_complete_in_reverse_order(self, _):
        self.write_events(1, [self.large, self.last])
        path = Path("coverage/shard-1.jsonl")
        events = path.read_text(encoding="utf-8").splitlines()
        events.insert(6, events.pop(3))
        path.write_text("\n".join(events), encoding="utf-8")
        run_shard(1, 2)
        record = Path("coverage/flutter-coverage-1/suites.json")
        self.assertEqual(json.loads(record.read_text(encoding="utf-8"))["cases"],
                         {self.large: ["case"], self.last: ["case"]})

    @patch("flutter_test_shards.subprocess.run")
    def test_completion_before_start_is_rejected(self, _):
        self.write_events(1, [self.large, self.last])
        path = Path("coverage/shard-1.jsonl")
        events = path.read_text(encoding="utf-8").splitlines()
        events[2], events[3] = events[3], events[2]
        path.write_text("\n".join(events), encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Unmatched"):
            run_shard(1, 2)

    @patch("flutter_test_shards.subprocess.run")
    def test_changed_receipt_or_lcov_cannot_pass_merge(self, _):
        self.write_events(1, self.files)
        run_shard(1, 1)
        root = Path("coverage/flutter-coverage-1")
        manifest = root / "suites.json"
        data = json.loads(manifest.read_text(encoding="utf-8"))
        for key in ("revision", "run", "attempt", "shard", "count", "cases"):
            with self.subTest(key=key), self.assertRaises(ValueError):
                manifest.write_text(json.dumps({**data, key: "wrong"}), encoding="utf-8")
                combine(root.parent)
        manifest.write_text(json.dumps(data), encoding="utf-8")
        (root / "lcov.info").write_bytes(b"tampered")
        with self.assertRaisesRegex(ValueError, "provenance"):
            combine(root.parent)
