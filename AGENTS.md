# AGENTS.md

Guidance for AI agents editing this repository. OpenCode loads this file
automatically. Keep it short: omit anything visible in the tree or the README.

## Scope

This repository ships OpenCode prompts, not documentation. The artifacts are
`agents/*.md` and `skills/<id>/SKILL.md`, plus `install.sh`, which links both
into an OpenCode configuration. There is no application code, build target, or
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

## Checking a change

1. Compare the changed file with its siblings.
2. Run `opencode reload`, then confirm the agent with
   `opencode debug agents | jq -r '.[].id'`.
3. Test the installer in a temporary target:

   ```sh
   ./install.sh --target "$(mktemp -d)" --dry-run
   ```

Do not test the installer against `~/.config/opencode`. Do not delete anything
outside a temporary directory. Do not commit or push unless the user asks.
