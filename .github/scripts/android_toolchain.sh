#!/usr/bin/env bash
# Overlap the missing Android packages with Java, Gradle and Flutter restore.
set -euo pipefail
state="${RUNNER_TEMP:?}/android-packages"
case "${1:?expected start or wait}" in
  start)
    mkdir "$state"
    nohup bash "$0" install > "$state/install.log" 2>&1 </dev/null &
    ;;
  install)
    status=0
    manager="${ANDROID_HOME:?}/cmdline-tools/latest/bin/sdkmanager"
    timeout 5m "$manager" --install 'ndk;28.2.13676358' 'cmake;3.22.1' || status=$?
    printf '%s\n' "$status" > "$state/status.tmp"
    mv "$state/status.tmp" "$state/status"
    ;;
  wait)
    for ((i=0; i<310; i++)); do
      if [[ -f "$state/status" ]]; then
        cat "$state/install.log"
        exit "$(<"$state/status")"
      fi
      sleep 1
    done
    cat "$state/install.log" >&2
    echo "Android package setup did not finish" >&2
    exit 1
    ;;
  *) exit 2 ;;
esac
