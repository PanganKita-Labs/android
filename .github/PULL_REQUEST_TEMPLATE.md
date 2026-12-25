## Description

<!--
Explain the problem and the implemented change directly.
Focus on why the change is needed, not only what files changed.
-->

## Changes

<!-- List the important implementation changes. -->

-
-

## Type of change

- [ ] `feat` — new functionality
- [ ] `fix` — bug fix
- [ ] `docs` — documentation only
- [ ] `style` — formatting with no behavior change
- [ ] `refactor` — internal restructuring
- [ ] `perf` — measured performance improvement
- [ ] `test` — test-only change
- [ ] `chore` — maintenance
- [ ] `ci` — CI workflow change
- [ ] `build` — dependency or build-system change
- [ ] `research` — research, experiment, or validation work

## Areas affected

- [ ] Flutter application
- [ ] UI / design system
- [ ] Accessibility
- [ ] Localization
- [ ] Authentication / authorization
- [ ] Business onboarding or verification
- [ ] Food listings
- [ ] Inventory
- [ ] Reservations / pickup flow
- [ ] Location / maps
- [ ] Notifications
- [ ] Food eligibility / safety behavior
- [ ] Privacy / personal data
- [ ] Analytics / impact measurement
- [ ] Matching / ranking
- [ ] Backend / API
- [ ] Tests / fixtures
- [ ] CI / developer tooling
- [ ] Documentation
- [ ] Research

## AI contribution disclosure

<!--
Select exactly one. Responsible AI use is welcome; human review and
communication are required for AI-assisted and agent-generated PRs.
See CONTRIBUTING.md for the policy.
-->

- [ ] No generative AI used
- [ ] AI-assisted contribution, reviewed and verified by a human
- [ ] Mostly or fully agent-generated contribution, reviewed and verified by a human

<!-- If you used AI, repeat the first three fields for each combination.
     Copy the exact model ID or full versioned name and reasoning effort
     from the session. Record "Auto" where selected and "not shown" for
     details the tool hides. Do not guess.
     Describe what you personally reviewed and which checks you ran.
     Keep prompts, transcripts, secrets and personal information private. -->

**AI tool and what it helped with (if used)**

**Exact model ID or full versioned name**

**Reasoning effort**

**Human review, validation, and outstanding limitations**

## Verification

<!--
Include only commands actually run and their results. These are Flutter
source-change examples, not mandatory commands for Markdown-only PRs.
For pure documentation changes, show `git diff --check` and applicable link
checks. See CONTRIBUTING.md. Mark unexecuted checks not applicable.
-->

```text
cd app

dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
dart run dart_code_linter:metrics analyze lib
dart run dartrics analyze --snapshot none --strict-dismiss --fatal-warnings lib
flutter test --coverage
```

## Screenshots or evidence

<!--
Required for visible UI changes.
Include before/after screenshots where useful.
Remove this section when it does not apply.
-->

## Product and domain integrity

- [ ] No reservation or inventory behavior changed
- [ ] Reservation/inventory changes preserve valid state transitions and prevent invalid quantities or overselling
- [ ] Food eligibility or safety behavior is unchanged, or the change is supported by documented requirements/evidence
- [ ] No unsupported regulatory, health, environmental, or competitor claims were introduced
- [ ] Location handling follows least-data and privacy principles
- [ ] Impact metrics distinguish measured values from estimates where applicable
- [ ] Matching/ranking behavior remains explainable and testable where applicable

## Mobile quality

- [ ] Loading, empty, error, and retry states are handled where relevant
- [ ] Visible UI works with text scaling
- [ ] Interactive controls have appropriate semantic labels
- [ ] Important information does not depend on color alone
- [ ] Tap targets and interaction states were considered
- [ ] User-facing strings are localization-ready
- [ ] Network failure or interrupted requests are handled where relevant

## Security and privacy

- [ ] No credentials, API keys, tokens, signing keys, or private configuration were committed
- [ ] Authorization is enforced at the appropriate boundary
- [ ] User-controlled input is validated
- [ ] Logs do not expose tokens, precise location, personal data, or other sensitive information
- [ ] New data collection is necessary and documented
- [ ] New dependencies were reviewed before being introduced
- [ ] Third-party assets have verified source, redistribution permission, and required attribution, or no third-party assets were added

## Checklist

- [ ] My branch contains one focused concern
- [ ] I reviewed and understand every changed line
- [ ] I added or updated relevant tests
- [ ] I updated relevant documentation
- [ ] Formatting passes
- [ ] Flutter analysis passes with fatal infos and warnings
- [ ] Dart Code Linter passes for the affected code
- [ ] Complexity checks pass for the affected code
- [ ] Tests pass
- [ ] I manually tested affected user-facing behavior where applicable
- [ ] I considered accessibility
- [ ] I considered security and privacy
- [ ] I considered food-safety implications where relevant
- [ ] I did not introduce undocumented assumptions as product requirements
- [ ] I disclosed AI involvement accurately and, if AI was used, personally reviewed and verified the changes

## Related issue

<!-- Example: Closes #123 -->
