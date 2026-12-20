"""Prove a bad installation, launch, service or assertion cannot become a pass."""

import subprocess
import unittest
from pathlib import Path
from unittest.mock import patch

from drive_smoke_apk import main, run_driver


class SingleLaunchTests(unittest.TestCase):
    def setUp(self):
        mock = patch("drive_smoke_apk.adb")
        self.adb = mock.start()
        self.addCleanup(mock.stop)
        self.steps = [
            "Success", "Starting: Intent { act=android.intent.action.MAIN }", "123",
            "The Dart VM service is listening on http://127.0.0.1:4444/test=/",
            "123", "3333", "",
        ]

    @patch("drive_smoke_apk.run_driver")
    def test_single_launch_preserves_driver_status_and_removes_forward(self, driver):
        for code in (0, 17):
            self.adb.reset_mock()
            driver.reset_mock()
            self.adb.side_effect = self.steps
            driver.return_value = code
            self.assertEqual(main("device", Path("test.apk")), code)
            driver.assert_called_once_with("http://127.0.0.1:3333/test=/")
            self.assertEqual(len(self.adb.call_args_list), 7)
            self.assertEqual(self.adb.call_args_list[0].args,
                             ("device", "install", "--no-streaming", "-t", "test.apk"))
            self.assertEqual(self.adb.call_args_list[1].args[1:4], ("shell", "am", "start"))
            self.adb.assert_called_with("device", "forward", "--remove", "tcp:3333")

    @patch("drive_smoke_apk.run_driver")
    @patch("drive_smoke_apk.time.sleep")
    def test_slow_process_creation_waits_without_another_start(self, sleep, driver):
        missing = subprocess.CalledProcessError(1, "pidof", output="")
        self.adb.side_effect = [*self.steps[:2], missing, *self.steps[2:]]
        driver.return_value = 0
        self.assertEqual(main("device", Path("test.apk")), 0)
        launches = [call.args for call in self.adb.call_args_list if "start" in call.args]
        self.assertEqual(len(launches), 1)
        self.assertNotIn("-W", launches[0])
        sleep.assert_called_once()
        driver.assert_called_once()

    @patch("drive_smoke_apk.run_driver")
    @patch("drive_smoke_apk.time.monotonic", side_effect=[0, 0, 31, 62])
    def test_missing_process_times_out_without_running_driver(self, clock, driver):
        self.adb.side_effect = self.steps[:2]
        with self.assertRaises(TimeoutError):
            main("device", Path("test.apk"))
        self.assertEqual(self.adb.call_count, 2)
        driver.assert_not_called()

    @patch("drive_smoke_apk.run_driver")
    def test_device_error_is_terminal(self, driver):
        offline = subprocess.CalledProcessError(1, "adb", output="device offline")
        self.adb.side_effect = [*self.steps[:2], offline]
        with self.assertRaises(subprocess.CalledProcessError):
            main("device", Path("test.apk"))
        driver.assert_not_called()

    @patch("drive_smoke_apk.run_driver")
    def test_install_launch_and_process_errors_are_terminal(self, driver):
        for index, invalid in (
            (0, "Failure"), (1, "Error: activity"), (2, "123 456"), (4, "999"), (5, ""),
        ):
            self.adb.reset_mock()
            self.adb.side_effect = [*self.steps[:index], invalid]
            with self.subTest(index=index), self.assertRaises(RuntimeError):
                main("device", Path("test.apk"))
            self.assertEqual(self.adb.call_count, index + 1)
        driver.assert_not_called()

    @patch("drive_smoke_apk.run_driver")
    @patch("drive_smoke_apk.time.sleep")
    def test_temporary_pid_gap_requires_same_live_process(self, sleep, driver):
        missing = subprocess.CalledProcessError(1, "pidof", output="")
        self.adb.side_effect = [*self.steps[:4], missing, *self.steps[3:]]
        driver.return_value = 0
        self.assertEqual(main("device", Path("test.apk")), 0)
        sleep.assert_called_once()
        driver.assert_called_once()
        calls = [call.args for call in self.adb.call_args_list]
        self.assertEqual(sum("start" in args for args in calls), 1)
        self.assertEqual(sum("--pid=123" in args for args in calls), 2)

    @patch("drive_smoke_apk.run_driver")
    @patch("drive_smoke_apk.time.sleep")
    @patch("drive_smoke_apk.time.monotonic", side_effect=[0, 0, 0, 0, 0, 0, 61])
    def test_stale_service_alone_cannot_pass(self, clock, sleep, driver):
        missing = subprocess.CalledProcessError(1, "pidof", output="")
        self.adb.side_effect = [*self.steps[:4], missing]
        with self.assertRaisesRegex(TimeoutError, "Flutter service"):
            main("device", Path("test.apk"))
        driver.assert_not_called()

    @patch("drive_smoke_apk.run_driver")
    def test_unrelated_service_is_rejected_without_relaunch(self, driver):
        self.adb.side_effect = [*self.steps[:3], self.steps[3].replace("127.0.0.1", "example.org"), "999"]
        with self.assertRaisesRegex(RuntimeError, "exited"):
            main("device", Path("test.apk"))
        driver.assert_not_called()

    @patch("drive_smoke_apk.run_driver", side_effect=subprocess.TimeoutExpired("dart", 600))
    def test_timeout_removes_forward(self, driver):
        self.adb.side_effect = self.steps
        with self.assertRaises(subprocess.TimeoutExpired):
            main("device", Path("test.apk"))
        driver.assert_called_once()
        self.adb.assert_called_with("device", "forward", "--remove", "tcp:3333")

    @patch("builtins.print")
    @patch("drive_smoke_apk.subprocess.run")
    def test_driver_address_is_not_logged(self, run, output):
        uri = "http://127.0.0.1:3333/test=/"
        run.return_value = subprocess.CompletedProcess([], 14, "connecting to " + uri)
        self.assertEqual(run_driver(uri), 14)
        self.assertNotIn(uri, str(output.call_args))
        self.assertEqual(run.call_args.kwargs["env"]["VM_SERVICE_URL"], uri)
