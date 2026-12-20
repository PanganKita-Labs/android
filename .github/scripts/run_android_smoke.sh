#!/usr/bin/env bash
# Run inside android-emulator-runner while the emulator remains booted.
# Requires locked dependencies, GNU timeout, Flutter, adb and emulator-5554.
# On failure, writes diagnostic artifacts to SMOKE_ARTIFACT_DIR or RUNNER_TEMP.
set -euo pipefail
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
artifact_dir="${SMOKE_ARTIFACT_DIR:-${RUNNER_TEMP:-/tmp}/android-smoke}"
mkdir -p "$artifact_dir"

# A stalled device must not block the other diagnostics or artifact upload.
bounded_adb() {
  timeout --kill-after=2s 10s adb "$@"
}

capture_failure() {
  local result=$?
  if [[ "$result" -ne 0 ]]; then
    echo "Android smoke failed (exit $result). Collecting emulator evidence..."
    bounded_adb devices -l > "$artifact_dir/devices.txt" 2>&1 || true
    bounded_adb logcat -d -v time -s flutter:E AndroidRuntime:E ActivityManager:E \
      > "$artifact_dir/startup-errors.txt" 2>&1 || true
    if ! bounded_adb exec-out screencap -p > "$artifact_dir/failure-screen.png" 2>/dev/null ||
        [[ ! -s "$artifact_dir/failure-screen.png" ]]; then
      rm -f "$artifact_dir/failure-screen.png" || true
    fi
  fi
  exit "$result"
}
trap capture_failure EXIT
cd "$repo_root/app"
if [[ -n "${EXPECTED_API_LEVEL:-}" ]]; then
  actual_api="$(bounded_adb -s emulator-5554 shell getprop ro.build.version.sdk)"
  if [[ "${actual_api%$'\r'}" != "$EXPECTED_API_LEVEL" ]]; then
    echo "Expected Android API $EXPECTED_API_LEVEL, got $actual_api" >&2
    exit 1
  fi
fi

# Local runs can still exercise the original build-and-test path.
if [[ ${SMOKE_PREBUILT:-false} == true ]]; then
  timeout --kill-after=10s 11m python3 ../.github/scripts/fetch_smoke_apk.py
  unset GH_TOKEN
  timeout --kill-after=30s 12m flutter drive --no-pub --debug -d emulator-5554 \
    --use-application-binary="$RUNNER_TEMP/smoke.apk" \
    --driver=test_driver/launch_smoke_driver.dart \
    --target=integration_test/launch_smoke_test.dart
else
  timeout --kill-after=30s 12m flutter test --no-pub \
    integration_test/launch_smoke_test.dart -d emulator-5554 --reporter expanded
fi
