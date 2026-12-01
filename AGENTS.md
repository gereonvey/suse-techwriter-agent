# AGENTS.md

Guidance for AI agents editing this repository. OpenCode loads this file
automatically. Keep it short: omit anything visible in the tree or the README.

## Scope

This repository ships OpenCode prompts, not documentation. The artifacts are
`agents/*.md` and `skills/<id>/SKILL.md`, plus `install.sh`, which links both
into an OpenCode configuration. `claude/` holds a Claude Code port of the
agent (`claude/agents/suse-techwriter.md`) and its permission rules
(`claude/settings.snippet.json`). The skills are shared by both tools. There is no application code, build target, or
test suite. Do not add DAPS projects, product documentation, build output, or
translations here.

## Source of truth

- The skills define the rules. When this file or `README.md` disagrees with a
  skill, the skill wins.
- A user project's own `AGENTS.md`, DC file, and style configuration win over
  everything here.
- Load a skill instead of restating its rules from memory.

## Format

- Skills are following the OpenCode skill format, 
  as documented here: https://opencode.ai/docs/skills/
- Agents are following the OpenCode agent format in MarkDown with frontmatter, 
  as documented here: https://opencode.ai/docs/agents/ 
- The Claude Code port in `claude/agents/` follows the Claude Code subagent
  format, as documented here: https://code.claude.com/docs/en/sub-agents

## Editing a skill

- The directory name is the skill ID. Renaming it breaks existing links and
  `@` references.
- Every skill needs a frontmatter `description`. Without one, OpenCode does not
  advertise it. `name` is only a display label. State which companion skill
  covers the other format.
- `SKILL.md` holds what an agent needs on every run. Full rule sets go in
  `references/*-conventions.md`, copy-ready markup in
  `references/*-element-examples.md`. Keep long code blocks out of `SKILL.md`,
  and keep `references/` inside the skill directory so it travels with the link.
- Keep the ownership boundaries. The format skills own layout, structure, and
  markup. `suse-documentation-style` owns language. `suse-daps` owns toolchain
  execution. Name the companion skill instead of duplicating its rules.
- Update the catalog in `README.md` when a component changes.

## Editing the agent

- Keep `mode: all` so the agent runs as a primary agent and as a subagent.
- Keep access narrow. `daps`, `xmllint`, and read-only `git` are allowed. Other
  shell commands ask first. `git push` and `git reset --hard` are denied.
- Keep the guardrails. No invented product names, versions, menu paths,
  defaults, command output, or dates. No silent changes to technical meaning.
  No edits to generated files such as `build/` and `l10n/`.
- Keep the report format and the shared severity scale: Errors, Warnings,
  Suggestions, For suse-documentation-style.

## Editing the Claude Code port

- `agents/suse-techwriter.md` is the source. When you change its prompt body or
  permissions, mirror the change in `claude/agents/suse-techwriter.md` and
  `claude/settings.snippet.json`. Do not edit the OpenCode agent to suit Claude.
- Claude subagent frontmatter holds only `tools`, `skills`, and similar fields.
  Path and command rules belong in `claude/settings.snippet.json`.
- Keep `Agent` out of `tools` to match `subagent: deny`, and keep the same
  `deny` rules and guardrails as the OpenCode agent.
- Do not duplicate skills under `claude/`. Both tools read `skills/`.

## Checking a change

1. Compare the changed file with its siblings.
2. Run `opencode reload`, then confirm the agent with
   `opencode debug agents | jq -r '.[].id'`.
3. Test the installer in a temporary target:

   ```sh
   ./install.sh --target "$(mktemp -d)" --dry-run
   ```

   To test the Claude install, pass a temporary directory to `--claude-dir` as
   well. `--target` alone never touches `~/.claude`.

4. For the Claude port, check that the JSON parses and the frontmatter is valid:

   ```sh
   python3 -m json.tool claude/settings.snippet.json
   ```

   Then start Claude Code in this directory and confirm the agent with `/agents`.

Do not test the installer against `~/.config/opencode`. Do not delete anything
outside a temporary directory. Do not commit or push unless the user asks.
