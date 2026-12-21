# Testing, Quality & Structural Verification

Read `docs/ARCHITECTURE.md` first.

This document defines testing boundaries, test doubles, quality gates,
structural verification, and Graphify expectations.

**Current implementation:** The Flutter demonstration has unit and feature
widget tests under `app/test/` and an Android launch smoke test under
`app/integration_test/`. They validate local prototype behavior, not live
backend transactions or production integrations.

Run the seller suites with `flutter test test/features/merchant_preview`
from `app/`. Shared setup stays in `test/helpers/` and the bundle-wide
asset contract stays at `test/preview_assets_test.dart`.

## Testing principle

Test behavior at the narrowest useful level.

Do not test private implementation details merely to increase coverage.

## Unit tests

Use unit tests for:

- state transitions;
- calculations;
- validation;
- repository behavior;
- deterministic filtering/ranking logic;
- pure time/deadline logic.

Keep these tests fast and deterministic.

## Widget tests

Use widget tests for:

- meaningful rendering;
- interaction;
- navigation;
- state-dependent presentation;
- loading/empty/error states;
- important accessibility/semantic behavior where practical.

Avoid tests that simply restate Flutter framework behavior.

## Integration / E2E

Do not add broad E2E coverage before a stable meaningful journey exists.

Once a full prototype journey becomes stable, critical end-to-end/integration
coverage is appropriate.

Prefer a small number of meaningful journeys over a large brittle suite.

## Test doubles

Prefer simple fakes/mocks only where necessary.

When a future task introduces deterministic mock repositories, they may be
sufficient for the relevant tests; none exist in the current baseline.

Do not build elaborate mocking infrastructure when a small in-memory fake is
clearer.

## Determinism

Tests involving:

- current time;
- deadlines;
- expiration;
- ranking;
- fixture values;

must remain deterministic.

Avoid uncontrolled direct clock access in pure domain logic.

## Quality gate

Architecture must work with the repository quality gate.

Do not suppress quality rules to preserve an architectural preference.

Current work should continue to satisfy:

```powershell
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
dart run dart_code_linter:metrics analyze --fatal-style --fatal-performance --fatal-warnings lib
dart run dart_code_linter:metrics check-unused-code --analyze-private-members lib
dart run dart_code_linter:metrics check-unused-files lib
dart run dart_code_linter:metrics check-unnecessary-nullable lib
dart run dartrics analyze --snapshot none --strict-dismiss --fatal-warnings lib
flutter test --coverage
```

Then from the repository root:

```powershell
git diff --check
```

A structural change is not complete while required checks fail.

## CI test evidence

The Quality workflow distributes complete Flutter suites across six runners.
The required Quality gate verifies successful jobs, matches every completed
case by suite path and name (including repeated names), and merges line
coverage. Missing, skipped, failed, repeated or incomplete results fail the
gate. The gate verifies the artifact digests, checkout revision, run, attempt,
partition and LCOV checksums before merging. It never rewrites expectations.
Use a fresh full run for a new measurement. Partial reruns cannot combine
artifacts across attempts.

When deliberately adding, moving or renaming tests, run the full suite from
`app/` and review the inventory diff alongside the affected test sources.
Keep every existing assertion. The following commands use the pinned Flutter
SDK and Python 3.

```sh
flutter test --coverage --file-reporter=json:coverage/full.jsonl
python ../.github/scripts/flutter_test_shards.py --record coverage/full.jsonl
git diff -- ../.github/scripts/flutter_test_names.json
```

Android Build checks the regular debug app. Android Launch Smoke builds the
x86_64 integration entrypoint once while fresh API 24, 29, 35 and 36 emulators
boot. System image installation overlaps Flutter setup. A separate process
downloads the APK while the emulator boots, keeping the read token out of
the emulator and test runner. Each job checks the device API, current run
and attempt, SHA-256 archive digest and Git revision before installing the
test APK. The script installs the APK once with ADB's non-streaming mode,
starts the launcher activity once and connects the integration driver to
that process. This avoids Flutter's automatic launch attempts. Failure
screenshots are taken before the emulator exits. The host driver requires
successful completion of the welcome assertions. Each API runs the
whole launch test. There is only one such test to distribute. Never reuse a
device containing application state. A full new run produces a new artifact.

## Measuring CI

Use the same app revision, workflow inputs and runner class for comparisons.
For each GitHub Actions run, record the first attempt, including failures and
cancellations. From the repository root, replace `RUN_ID` with the numeric ID.

```sh
gh api repos/{owner}/{repo}/actions/runs/RUN_ID/attempts/1
gh api repos/{owner}/{repo}/actions/runs/RUN_ID/attempts/1/jobs
gh run view RUN_ID --attempt 1 --log
```

Measure elapsed time from the earliest workflow creation to the last required
completion. Sum job durations separately for runner usage. Include queueing,
setup, transfers, artifact verification and cleanup. Report medians and the
nearest-rank p95 for matched runs, recording cache hits and misses separately.
Record emulator image installation, AVD creation, boot, APK installation and
test completion from timestamped job logs. Build and device setup overlap.
Do not add their durations to estimate elapsed time.

## Lint compatibility

Do not weaken lint rules simply because a chosen architecture produces
warnings.

If architecture repeatedly conflicts with quality rules, reconsider the
architecture.

## Complexity

Configured complexity thresholds are hard constraints.

Do not silence complexity findings by merely moving the same complexity into a
different file.

Reduce responsibility or simplify behavior.

## Graphify

Use Graphify according to repository agent instructions for non-trivial
structural work.

Especially useful before:

- moving feature boundaries;
- changing many imports;
- extracting shared concepts;
- changing routing;
- replacing repositories;
- broad state-management refactors.

Typical commands:

```text
graphify query "<question>" --graph graphify-out/graph.json
graphify path "<A>" "<B>" --graph graphify-out/graph.json
graphify explain "<symbol>" --graph graphify-out/graph.json
```

If no graph exists:

```text
graphify extract . --code-only
```

After validated structural source changes:

```text
graphify update .
```

The graph informs engineering judgment; it does not replace it.

## Structural review questions

Before accepting a non-trivial change, ask:

- Did this add a new dependency direction?
- Did it create a feature cycle?
- Did implementation detail leak across a boundary?
- Did code move into `shared/` without real reuse?
- Did a barrel expose internal implementation?
- Did state become more global than necessary?
- Did testability improve or degrade?
- Is the new abstraction justified by a current problem?

## Coverage

Coverage is evidence, not the goal.

Once these capabilities exist, prioritize meaningful tests for:

- critical state transitions;
- repository contracts;
- consumer flow;
- merchant flow;
- error and empty states.

Do not write low-value tests solely to inflate a percentage.
