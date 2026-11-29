# QA Test Docs — a skill for QA students

An AI skill that helps you **write and review test documentation**: checklists, test cases and bug reports. It works from text requirements, user stories or API specs (OpenAPI / Postman), and replies in Russian or English — whichever you write in.

It does two things:

- **Create** — asks about gaps in the requirements first, then writes the document and explains which techniques it used and why.
- **Review** — points out problems in your work and shows how to fix each one. No scores.

The skill is plain instructions (Markdown files), no scripts. It runs in claude.ai, Claude Code, ChatGPT and Codex.

## Download

Get the latest `qa-test-docs-<version>.zip` from [Releases](https://github.com/vladimir-tl/qa-spec-skill/releases). Do not use GitHub's "Download ZIP" button — that archive has the wrong structure and contains test files you don't need.

## Install

### Quick install with npx (Claude Code, Codex, Cursor and other agents)

If you have Node.js, one command downloads the skill straight from GitHub — no zip needed:

```bash
npx skills add vladimir-tl/qa-spec-skill
```

It asks which agent to install for and whether to install globally or into the current project. To update later, run the same command again. This does not work for claude.ai and ChatGPT — use the zip for them (see below).

### claude.ai (web and desktop app)

1. Turn on code execution: **Settings → Capabilities → Code execution and file creation**. Skills don't work without it.
2. Open **[Customize → Skills](https://claude.ai/customize/skills)**, click **+**, then **Create skill → Upload a skill**.
3. Pick the downloaded zip. Do not unpack it.
4. Make sure the skill is turned on in the list.

### Claude Code

Unpack the zip into your skills folder:

```bash
mkdir -p ~/.claude/skills
unzip qa-test-docs-*.zip -d ~/.claude/skills/
```

The skill must end up at `~/.claude/skills/qa-test-docs/SKILL.md`. To use it in one project only, unpack into `.claude/skills/` inside that project instead. Restart Claude Code.

### Codex (CLI, IDE extension, ChatGPT desktop app)

```bash
mkdir -p ~/.agents/skills
unzip qa-test-docs-*.zip -d ~/.agents/skills/
```

The skill must end up at `~/.agents/skills/qa-test-docs/SKILL.md`. For one repository only, use `.agents/skills/` in the repo. If the skill does not show up, restart Codex.

### ChatGPT

Skills in ChatGPT are available on **Business, Enterprise, Edu and Healthcare** plans. Your workspace admin may need to allow skill uploads.

1. In the sidebar, open **Plugins**, then the **Skills** tab.
2. Click **Add → Upload from your computer** and pick the zip.
3. Wait for the scan to finish. If the skill is marked "Needs Review", your admin has to approve it.

**On Plus / Pro** there are no skills, but you can make a Custom GPT:

1. **Explore GPTs → Create → Configure**.
2. Paste the text of `qa-test-docs/SKILL.md` (without the `---` block at the top) into **Instructions**.
3. Upload all files from `qa-test-docs/references/` under **Knowledge**.

This works a bit worse than a real skill, but it's the same rules.

## Check that it works

Start a new chat and send:

> Write a checklist for a login form: email and password, password 8–20 characters.

The skill should first ask you about unclear requirements (for example, which email formats are valid), and only then write the checklist. If you get a checklist right away with no questions, the skill is probably not on.

For a review, paste your work:

> Проверь мои тест-кейсы: …

## Update

Check which version you have: it's in `SKILL.md`, the `version:` line at the top. What changed between versions is in [CHANGELOG.md](CHANGELOG.md).

To update, remove the old version and install the new zip the same way (if you installed with npx, just run `npx skills add vladimir-tl/qa-spec-skill` again):

- **claude.ai / ChatGPT** — delete the skill from the Skills list, then upload the new zip.
- **Claude Code / Codex** — delete the `qa-test-docs` folder, then unpack the new zip.

## Report a problem

If the skill gives a wrong or strange answer, [open an issue](https://github.com/vladimir-tl/qa-spec-skill/issues) with the skill version, where you ran it (claude.ai, ChatGPT…), your prompt and the answer.

## For maintainers

- Rules and decisions: [SPEC.md](SPEC.md). Skill: `skills/qa-test-docs/`. Test prompts: `evals/` — kept outside the skill folder so `npx skills add` does not install them. The repo root is a Claude Code plugin (`.claude-plugin/plugin.json`), so run them with `claude plugin eval .` from the repo root.
- Release:
  1. Bump `metadata.version` in `skills/qa-test-docs/SKILL.md` and `version` in `.claude-plugin/plugin.json`, and add a section to `CHANGELOG.md`.
  2. `./scripts/build-zip.sh` → `dist/qa-test-docs-<version>.zip`.
  3. `git tag v<version> && git push --tags`, then create a GitHub Release for the tag and attach the zip.
