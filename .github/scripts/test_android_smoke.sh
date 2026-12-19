#!/usr/bin/env bash
# Exercise the smoke runner without an Android SDK or a real device.
set -euo pipefail
runner="$(dirname "${BASH_SOURCE[0]}")/run_android_smoke.sh"
scratch="$(mktemp -d /tmp/android-smoke.XXXXXXXX)"
[[ $(realpath "$scratch") == "$(realpath /tmp)"/android-smoke.???????? ]]
trap 'rm -rf -- "${scratch:?}"' EXIT
export PATH="$scratch:$PATH"

# Only shorten deadlines for the deliberately stalled commands.
cat > "$scratch/timeout" <<'SH'
#!/usr/bin/env bash
echo "$1 $2 $3" >> "$SMOKE_ARTIFACT_DIR/deadlines"
if [[ $SCENARIO:$3 == hung:flutter || $SCENARIO:$4 == broken-adb:devices ]]; then
  shift 2
  exec /usr/bin/timeout --kill-after=1s 1s "$@"
fi
exec /usr/bin/timeout "$@"
SH
cat > "$scratch/flutter" <<'SH'
#!/usr/bin/env bash
echo "$*" >> "$SMOKE_ARTIFACT_DIR/flutter"
if [[ $SCENARIO == hung ]]; then exec sleep 5; fi
if [[ $SCENARIO != success ]]; then exit 42; fi
SH
cat > "$scratch/adb" <<'SH'
#!/usr/bin/env bash
if [[ $* == '-s emulator-5554 shell getprop ro.build.version.sdk' ]]; then
  printf '24\r\n'
  exit 0
fi
echo "$*"
if [[ $SCENARIO == broken-adb && $1 == devices ]]; then exec sleep 5; fi
if [[ $SCENARIO == broken-adb ]]; then exit 7; fi
SH
chmod +x "$scratch"/{timeout,flutter,adb}

check() {
  echo "Testing Android smoke scenario $1"
  export SCENARIO="$1" SMOKE_ARTIFACT_DIR="$scratch/$1"
  export EXPECTED_API_LEVEL="${3:-24}"
  local status=0 dir="$SMOKE_ARTIFACT_DIR"
  bash "$runner" || status=$?
  [[ $status == "$2" ]]
  local expected='--kill-after=2s 10s adb'
  if [[ $SCENARIO == wrong-api ]]; then
    [[ ! -e "$dir/flutter" ]]
  else
    [[ $(<"$dir/flutter") == 'test --no-pub integration_test/launch_smoke_test.dart -d emulator-5554 --reporter expanded' ]]
    expected+=$'\n--kill-after=30s 12m flutter'
  fi
  if [[ $status == 0 ]]; then
    [[ ! -e "$dir/devices.txt" ]]
  else
    for _ in 1 2 3; do expected+=$'\n--kill-after=2s 10s adb'; done
    grep -qx 'devices -l' "$dir/devices.txt"
    grep -qx 'logcat -d -v time -s flutter:E AndroidRuntime:E ActivityManager:E' "$dir/startup-errors.txt"
    if [[ $SCENARIO == broken-adb ]]; then
      [[ ! -e "$dir/failure-screen.png" ]]
    else
      grep -qx 'exec-out screencap -p' "$dir/failure-screen.png"
    fi
  fi
  [[ $(<"$dir/deadlines") == "$expected" ]]
}

check success 0
check failure 42
check hung 124
check broken-adb 42
check wrong-api 1 36
