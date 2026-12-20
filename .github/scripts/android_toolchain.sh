#!/usr/bin/env bash
# Overlap independent downloads. Join each one before using its output.
set -euo pipefail
task="${2:-build}"
case "$task" in
  build|image|apk) ;;
  *) exit 2 ;;
esac
state="${RUNNER_TEMP:?}/android-$task"

prepare() {
  case "$task" in
    build)
      "${ANDROID_HOME:?}/cmdline-tools/latest/bin/sdkmanager" --install \
        'ndk;28.2.13676358' 'cmake;3.22.1' ;;
    image)
      "${ANDROID_HOME:?}/cmdline-tools/latest/bin/sdkmanager" --install \
        "system-images;android-${EXPECTED_API_LEVEL:?};google_apis;x86_64" --channel=0 ;;
    apk)
      python3 "$(dirname "${BASH_SOURCE[0]}")/fetch_smoke_apk.py" ;;
  esac
}

case "${1:?expected start or wait}" in
  start)
    mkdir "$state"
    nohup bash "$0" worker "$task" > "$state/install.log" 2>&1 </dev/null &
    ;;
  worker)
    status=0
    deadline=5m
    if [[ "$task" == apk ]]; then deadline=11m; fi
    timeout --kill-after=10s "$deadline" bash "$0" prepare "$task" || status=$?
    echo "Android $task preparation took ${SECONDS}s (exit $status)"
    printf '%s\n' "$status" > "$state/status.tmp"
    mv "$state/status.tmp" "$state/status"
    ;;
  prepare) prepare ;;
  wait)
    [[ -d "$state" ]] || exit 1
    while (( SECONDS < 680 )); do
      if [[ -f "$state/status" ]]; then
        cat "$state/install.log"
        exit "$(<"$state/status")"
      fi
      sleep 0.2
    done
    cat "$state/install.log" >&2
    echo "Android $task preparation did not finish" >&2
    exit 1
    ;;
  *) exit 2 ;;
esac
