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
        events = [{"type": "start"}] + [
            {"type": "suite", "suite": {"path": str(Path(name).absolute())}}
            for name in loaded
        ]
        if success is not None:
            events.append({"type": "done", "success": success})
        Path("coverage").mkdir(exist_ok=True)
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
