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
if [[ -n "${GH_TOKEN:-}" ]]; then exit 99; fi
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

cat > "$scratch/python3" <<'SH'
#!/usr/bin/env bash
[[ "$1" == */.github/scripts/fetch_smoke_apk.py || "$1" == .github/scripts/fetch_smoke_apk.py ]] || exit 99
[[ "$GH_TOKEN" == fixture ]] || exit 98
if [[ $SCENARIO == invalid ]]; then exit 27; fi
SH
chmod +x "$scratch/python3"
toolchain="$(dirname "$runner")/android_toolchain.sh"
export SMOKE_PREBUILT=true EXPECTED_API_LEVEL=24
for scenario in success failure invalid; do
  export SCENARIO="$scenario" SMOKE_ARTIFACT_DIR="$scratch/drive-$scenario"
  export RUNNER_TEMP="$scratch/$scenario-temp"
  mkdir "$RUNNER_TEMP" "$SMOKE_ARTIFACT_DIR"
  GH_TOKEN=fixture bash "$toolchain" start apk
  status=0
  bash "$runner" || status=$?
  case "$scenario" in
    invalid)
      [[ $status == 27 && ! -e "$SMOKE_ARTIFACT_DIR/flutter" ]]
      continue ;;
    failure) [[ $status == 42 && -f "$SMOKE_ARTIFACT_DIR/devices.txt" ]] ;;
    success) [[ $status == 0 ]] ;;
  esac
  expected="drive --no-pub --debug -d emulator-5554 --use-application-binary=$RUNNER_TEMP/smoke.apk"
  expected+=" --screenshot=$SMOKE_ARTIFACT_DIR"
  expected+=" --driver=test_driver/launch_smoke_driver.dart --target=integration_test/launch_smoke_test.dart"
  [[ $(<"$SMOKE_ARTIFACT_DIR/flutter") == "$expected" ]]
done

# Package preparation must join before Gradle, including on a failed install.
export ANDROID_HOME="$scratch/sdk"
manager="$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
mkdir -p "$(dirname "$manager")"
cat > "$manager" <<'SH'
#!/usr/bin/env bash
[[ "$*" == "$PACKAGES" ]] || exit 99
exit "$SDK_STATUS"
SH
chmod +x "$manager"
for result in 0 41; do
  export RUNNER_TEMP="$scratch/sdk-$result" SDK_STATUS="$result"
  mkdir "$RUNNER_TEMP"
  export PACKAGES='--install ndk;28.2.13676358 cmake;3.22.1'
  bash "$toolchain" start
  status=0
  bash "$toolchain" wait || status=$?
  [[ $status == "$result" ]]
  export PACKAGES='--install system-images;android-24;google_apis;x86_64 --channel=0'
  bash "$toolchain" start image
  status=0
  bash "$toolchain" wait image || status=$?
  [[ $status == "$result" ]]
done
