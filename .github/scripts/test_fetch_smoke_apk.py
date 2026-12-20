"""Reject missing producers, stale attempts and changed integration APKs."""

import hashlib
import io
import json
import unittest
from unittest.mock import patch
from zipfile import ZipFile

from fetch_smoke_apk import _published, _verify, _wait_for_artifact


class SmokeArtifactTests(unittest.TestCase):
    def test_digest_and_revision_must_both_match(self):
        stream = io.BytesIO()
        with ZipFile(stream, "w") as bundle:
            bundle.writestr("revision", "revision-a\n")
            bundle.writestr("app-debug.apk", b"apk")
        archive = stream.getvalue()
        digest = "sha256:" + hashlib.sha256(archive).hexdigest()
        self.assertEqual(_verify(archive, digest, "revision-a"), b"apk")
        with self.assertRaisesRegex(ValueError, "digest"):
            _verify(archive + b"changed", digest, "revision-a")
        with self.assertRaisesRegex(ValueError, "different revision"):
            _verify(archive, digest, "revision-b")

    def test_expired_ambiguous_and_wrong_run_artifacts_fail(self):
        item = {"name": "smoke-abc-1", "workflow_run": {"id": 42}, "expired": False}
        self.assertEqual(_published({"artifacts": [item]}, "42", item["name"]), item)
        for invalid in (
            [item, item], [], [dict(item, expired=True)],
            [dict(item, name="smoke-abc-2")], [dict(item, workflow_run={"id": 43})],
        ):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                _published({"artifacts": invalid}, "42", item["name"])

    @patch("fetch_smoke_apk._api")
    def test_failed_producer_is_terminal(self, api):
        job = {"name": "Build integration test APK", "conclusion": "failure"}
        api.return_value = json.dumps({"jobs": [job]})
        with self.assertRaisesRegex(RuntimeError, "did not succeed"):
            _wait_for_artifact("42", "smoke-abc-1")
        api.assert_called_once_with("runs/42/jobs")

    @patch("fetch_smoke_apk.time.sleep")
    @patch("fetch_smoke_apk._api")
    def test_waits_for_build_and_requires_exactly_one_artifact(self, api, sleep):
        job = {"name": "Build integration test APK"}
        item = {"name": "smoke-abc-1", "workflow_run": {"id": 42}, "expired": False}
        success = json.dumps({"jobs": [dict(job, conclusion="success")]})
        api.side_effect = [
            json.dumps({"jobs": [dict(job, conclusion=None)]}),
            success, json.dumps({"artifacts": [item]}),
            success, json.dumps({"artifacts": []}),
        ]
        self.assertEqual(_wait_for_artifact("42", item["name"]), item)
        sleep.assert_called_once()
        with self.assertRaises(ValueError):
            _wait_for_artifact("42", item["name"])

    @patch("fetch_smoke_apk.time.monotonic", side_effect=[0, 601])
    def test_missing_producer_times_out(self, _):
        with self.assertRaises(TimeoutError):
            _wait_for_artifact("42", "smoke-abc-1")
