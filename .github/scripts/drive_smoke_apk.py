"""Install and start one verified integration APK on a fresh emulator once."""

import os
from pathlib import Path
import re
import subprocess
import sys
import time


PACKAGE = "com.pangankitalabs.pangankita"
SERVICE = re.compile(r"Dart VM service is listening on http://127\.0\.0\.1:(\d+)(/[a-zA-Z0-9_=-]+/)")


def adb(serial: str, *args: str, timeout: int = 15) -> str:
    return subprocess.check_output(
        ["adb", "-s", serial, *args], text=True, timeout=timeout, stderr=subprocess.STDOUT,
        encoding="utf-8", errors="replace",
    ).strip()


def install(serial: str, apk: Path) -> None:
    started = time.monotonic()
    # A separate push and pm install avoid handing the APK to a streaming session.
    result = adb(serial, "install", "--no-streaming", "-t", str(apk), timeout=120)
    if "Success" not in result.splitlines() or "Failure" in result:
        raise RuntimeError("Package manager rejected the integration APK")
    print(f"Installed smoke APK in {time.monotonic() - started:.2f}s", flush=True)


def start(serial: str) -> str:
    # Let the driver establish readiness. Activity Manager's -W waits for
    # window drawing and can time out independently on a freshly booted API 36.
    result = adb(
        serial, "shell", "am", "start", "-a", "android.intent.action.MAIN",
        "-c", "android.intent.category.LAUNCHER", "--ez", "enable-checked-mode", "true",
        "--ez", "verify-entry-points", "true", "-n", f"{PACKAGE}/.MainActivity", timeout=60,
    )
    if "Starting: Intent" not in result or "Error:" in result:
        raise RuntimeError("Failed to launch the integration activity")
    return wait_for_process(serial)


def _process_id(serial: str) -> str | None:
    """pidof returns 1 while the activity's first process is being created."""
    try:
        pid = adb(serial, "shell", "pidof", PACKAGE)
    except subprocess.CalledProcessError as error:
        if error.returncode != 1 or error.output:
            raise
        return None
    if not pid.isdecimal():
        raise RuntimeError("Expected a single running application")
    return pid


def wait_for_process(serial: str) -> str:
    deadline = time.monotonic() + 30
    while time.monotonic() < deadline:
        pid = _process_id(serial)
        if pid is not None:
            return pid
        time.sleep(0.5)
    raise TimeoutError("The launched activity did not start a process")


def service(serial: str, pid: str) -> tuple[str, str]:
    """Wait for readiness of this one process, never relaunch the application."""
    deadline = time.monotonic() + 60
    while time.monotonic() < deadline:
        logs = adb(serial, "logcat", "-d", "-v", "raw", f"--pid={pid}", "flutter:I", "*:S")
        # pidof can be briefly empty during process initialization. A different
        # PID is a relaunch, and a log from an exited process cannot pass.
        current = _process_id(serial)
        if current not in (None, pid):
            raise RuntimeError("Android application exited during startup")
        match = SERVICE.search(logs)
        if match and current == pid:
            return match.group(1), match.group(2)
        time.sleep(1)
    raise TimeoutError("Flutter service was not ready within 60 seconds")


def run_driver(uri: str) -> int:
    # Pass the loopback service address only to the driver. Redact its session path.
    result = subprocess.run(
        ["dart.bat" if os.name == "nt" else "dart", "test_driver/launch_smoke_driver.dart"],
        env={**os.environ, "VM_SERVICE_URL": uri}, stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT, timeout=600, text=True, encoding="utf-8", errors="replace",
    )
    print(re.sub(r"(?:http|ws)://127\.0\.0\.1:\d+/\S*", "[local service]", result.stdout))
    return result.returncode


def main(serial: str, apk: Path) -> int:
    install(serial, apk)
    pid = start(serial)
    port, path = service(serial, pid)
    local = adb(serial, "forward", "tcp:0", f"tcp:{port}")
    if not local.isdecimal():
        raise RuntimeError("Invalid adb port")
    try:
        return run_driver(f"http://127.0.0.1:{local}{path}")
    finally:
        adb(serial, "forward", "--remove", f"tcp:{local}")


if __name__ == "__main__":
    sys.stdout.reconfigure(errors="backslashreplace")
    sys.exit(main("emulator-5554", Path(os.environ["RUNNER_TEMP"]) / "smoke.apk"))
