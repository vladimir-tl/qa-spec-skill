# Changelog

All notable changes to the `qa-test-docs` skill. The version lives in `skills/qa-test-docs/SKILL.md` (`metadata.version`).

Versioning:
- **Patch** (1.0.**1**) — wording fixes, clearer examples, no change in what the skill checks.
- **Minor** (1.**1**.0) — a new rule or check, a new supported input.
- **Major** (**2**.0.0) — changed templates or field names, so old outputs no longer match.

## [1.2.0] — 2026-11-30

- **Review only.** Create mode is removed: the skill no longer writes checklists, test cases or bug reports. On a "write …" request it says so and asks the student to send their own version for review.
- Descriptions in `SKILL.md`, README and the plugin manifests now say the skill reviews, not writes.

## [1.1.0] — 2026-11-29

- Test case titles: one title = one transition / one value — a title that lists two status transitions or two values is split into two cases.
- Test case titles: the condition is a state («при пустом поле customerName»), not the tester's action («поле оставляем пустым»).
- Install with one command: `npx skills add vladimir-tl/qa-spec-skill` (Claude Code, Codex, Cursor and other agents).
- Test prompts moved out of the skill folder, so npx installs only `SKILL.md` and `references/`.

## [1.0.0] — 2026-11-29

First release.

- Create and Review modes for checklists, test cases and bug reports.
- Inputs: text requirements, user stories, API specs (OpenAPI / Postman).
- Replies in the student's language (Russian or English), ignoring the language of whoever forwards the work.
- Checklist run results: every Failed row needs a bug ID.
- Test cases: split "and" actions, no skipped steps, flag suites with only positive cases; split desktop/mobile and UI layout vs functional flow; Expected Result must not contradict its Action; UI checks do not name the measuring tool.
- Bug reports: environment rules for UI vs API bugs, specific titles, steps are actions.
