<p align="center">
  <img src="avatar.svg" width="140" alt="Avatar of the SUSE TechWriter agent">
</p>

# SUSE Documentation AI Agent

OpenCode skills and an agent (with a Claude Code port) for writing and reviewing SUSE documentation. The
skills judge how a document is built and how it reads. The agent orchestrates
them for drafting, auditing, and polishing.

Everything here targets the [SUSE Documentation Style Guide](https://documentation.suse.com/style)
and the toolchains SUSE already uses. Product documentation is DocBook, SUSE
Best Practices Guides are AsciiDoc, and both are built with DAPS (DocBook
Authoring and Publishing Suite).

## Contents

| Component | Path | Purpose |
| --- | --- | --- |
| `suse-documentation-style` | `skills/suse-documentation-style/` | Language, grammar, tone, and terminology in any format |
| `suse-best-practices-guide` | `skills/suse-best-practices-guide/` | Layout, file structure, and AsciiDoc syntax for SUSE Best Practices Guides |
| `suse-product-documentation` | `skills/suse-product-documentation/` | Layout, file structure, and DocBook syntax for product documentation |
| `suse-daps` | `skills/suse-daps/` | Validating and building with DAPS, on the host or in the toolchain container |
| `suse-techwriter` | `agents/suse-techwriter.md` | Agent that selects the matching skill, performs the work, and validates with DAPS |
| `suse-techwriter` (Claude Code) | `claude/agents/suse-techwriter.md` | Claude Code port of the agent, with the OpenCode permissions translated roughly |
| Claude Code permissions | `claude/settings.snippet.json` | `allow`, `ask`, and `deny` rules to merge into a Claude Code `settings.json` |

## The skills

Each skill owns one concern. They are designed to run together, not to duplicate
each other.

### `suse-documentation-style` for language

Checks prose against the style guide's language chapters: American English,
terminology consistency, voice, sentence structure, headings, lists, tables,
links, alt text, and glossaries. It deliberately ignores markup, so it is safe
to run on Markdown, AsciiDoc, DocBook, or plain text.

- Use for wording work: *Is this sentence correct?*, *Is this consistent?*, and
  *Fix the tone.*
- Defers to: the format skills, for anything structural or syntactic.

### `suse-best-practices-guide` for AsciiDoc

Checks the DAPS directory tree, the `DC-SBP-*` document configuration (DC) file,
the root document and includes, metadata, the required article parts, and
AsciiDoc markup for lists, procedures, admonitions, code, cross-references,
figures, tables, Q&A, glossaries, callouts, includes, comments, and profiling.

- Use for: SUSE Best Practices Guides and other short AsciiDoc articles.
- Defers to: `suse-documentation-style` for wording.

### `suse-product-documentation` for DocBook

Checks the DAPS directory tree, the `DC-*` file, `MAIN` assembly, `ROOTID`,
book versus article structure, parts, prefaces, appendixes, structural elements,
index terms, and DocBook/XML markup in the GeekoDoc schema.

- Use for: books, guides, release notes, and Smart Docs assemblies in DocBook.
- Defers to: `suse-documentation-style` for wording.

### `suse-daps` for validation and builds

Runs DAPS against a `DC-*` file: validation, the CI extended checks, HTML,
single-HTML, and PDF builds, and error diagnosis. It works with a host
installation or with the SUSE DAPS toolchain container, for DocBook and AsciiDoc
documents alike.

- Use for: *Does this build?*, *Why did validation fail?*, and reproducing the
  SUSE documentation CI checks when `daps` is not installed locally.
- Defers to: the format skills for content findings, and
  `suse-documentation-style` for wording. It reports tool output, it does not
  review a document.

### Choosing between them

Format follows the project and its toolchain, not the length of the text.

| You have | Format | Skill |
| --- | --- | --- |
| `DC-*` plus `xml/` sources; books, guides, release notes, Smart Docs | DocBook | `suse-product-documentation` |
| `DC-SBP-*` plus `adoc/` sources; a SUSE Best Practices Guide | AsciiDoc | `suse-best-practices-guide` |
| Any text, any format, for language and tone | Format-agnostic | `suse-documentation-style` |
| Any document that must validate or build | DocBook or AsciiDoc | `suse-daps` |

Run the format skill **first**, then the language skill, so prose work is not
spent on sections that still move. Re-run the format skill if a language fix
changes a heading, title, or link text. Use `suse-daps` to validate or build
before you report a structural verdict.

### Reference files

`SKILL.md` holds the rules an agent needs on every run. Each skill also ships
deeper references and helper scripts that are used only when a task needs them:

- `docbook-conventions.md` and `asciidoc-conventions.md` contain the complete
  rule set.
- `element-examples.md` and `asciidoc-element-examples.md` contain copy-ready
  markup for each element.
- `naming-conventions.md` (in both format skills) covers file, directory, image,
  and identifier naming rules.
- `dc-and-docinfo.md` covers the Best Practices DC file and `docinfo.xml`
  metadata.
- `language-rules.md` contains the exhaustive language rules.
- `container.md` contains the full DAPS toolchain container reference.
- `scripts/check-adoc.py` (in `suse-best-practices-guide`) and
  `scripts/daps-container.sh` / `scripts/build-guide.sh` (in `suse-daps`)
  provide structural checks and host-or-container DAPS execution.

Supporting files are not loaded automatically. OpenCode passes the agent a list
of the skill's files, and the skill says which ones to open.

## The agent

`suse-techwriter` is a SUSE technical writer. It:

1. Determines the format from the repository: a `DC-*` file with `xml/` sources,
   or a `DC-SBP-*` file with `adoc/` sources. It asks once if the format is
   genuinely ambiguous.
2. Loads the matching format skill, `suse-documentation-style`, and `suse-daps`
   for validation and build work, plus the references the task needs.
3. Drafts, restructures, or reviews, including drafting from raw notes, tickets,
   and diagrams.
4. Validates with `daps -d <DC file> validate` and the project build, on the host
   or in the toolchain container.
5. Reports in the skills' shared format: **Errors**, **Warnings**,
   **Suggestions**, and **For suse-documentation-style**, each finding with
   file, location, rule, and fix.

The agent runs as a primary agent or a subagent, with `mode: all`. It edits
files when asked to fix and only reports otherwise. It refuses to invent
product names, versions, menu paths, command output, or dates, and it does not
commit or push. `daps`, `xmllint`, and read-only `git` commands are
pre-approved. Other shell commands ask first. `git push` and `git reset --hard`
are denied.

## Using this repository in OpenCode

### Prerequisites

- OpenCode V2 is installed.
- DAPS is installed and `daps` is on your `PATH`.

If DAPS is not installed locally, run it from the SUSE toolchain container
instead. The `suse-daps` skill covers pulling the image, validating a document,
building output, and reproducing the CI checks, and the agent loads it
automatically for validation and build work.

### In this repository

The project configuration is already in place:

```text
.opencode/agents -> ../agents
.opencode/skills -> ../skills
```

OpenCode discovers both, so the skills and the agent are available as soon as
you start it in this directory. After editing a skill or agent, run
`opencode reload` and verify:

```sh
opencode debug agents | jq -r '.[].id'
```

This lists the agent IDs and requires `jq`.

### In another project, or globally

Run the installer from this repository:

```sh
./install.sh
```

It links each agent and skill into `~/.config/opencode/agents` and
`~/.config/opencode/skills`, one entry at a time, so existing agents and skills
stay in place. The script skips an entry that is already there. With `--force`
it replaces a link, and it moves a real file or directory to
`<name>.bak-<timestamp>` instead of deleting it.

| Option | Effect |
| --- | --- |
| `--target DIR` | Install into another configuration directory, for example a project's `.opencode/` |
| `--claude-dir DIR` | Install the Claude Code agent and skills into `DIR` instead of `~/.claude` |
| `--no-claude` | Leave the Claude Code directory alone |
| `--copy` | Copy the files instead of linking them |
| `--dry-run` | Preview the changes and touch nothing |
| `--uninstall` | Remove only the links that point into this repository |

Then run `opencode reload`. The script exits with status 1 when it left a
conflict unresolved, which makes it usable in automation.

To do the same by hand, link one entry at a time. A link to the whole `skills/`
directory would nest inside an existing one:

```sh
mkdir -p ~/.config/opencode/{agents,skills}
ln -s "$PWD/agents/suse-techwriter.md" ~/.config/opencode/agents/
ln -s "$PWD/skills/suse-daps" ~/.config/opencode/skills/
# repeat for the other skill directories
```

For one project only, point the installer or the links at that project's
`.opencode/` directory. Keep whole directories: the skill ID comes from the
directory name, and the `references/` files must travel with `SKILL.md`.

## Using this repository in Claude Code

The skills use the standard `SKILL.md` format and work in Claude Code
unchanged. The agent needs the Claude port in `claude/`, because Claude Code
subagent frontmatter cannot hold per-path or per-command permission rules.
`./install.sh` also installs the Claude port and the skills into `~/.claude`,
but only when that directory already exists. With `--target`, it leaves
`~/.claude` alone unless you also pass `--claude-dir`. To link the files by
hand instead:

```sh
mkdir -p ~/.claude/{agents,skills}
ln -s "$PWD/claude/agents/suse-techwriter.md" ~/.claude/agents/
ln -s "$PWD/skills/suse-daps" ~/.claude/skills/
# repeat for the other skill directories
```

For one project only, use that project's `.claude/` directory instead.

The port differs from the OpenCode agent in these ways:

- Frontmatter lists `tools` and preloads the four skills with `skills`. It
  omits `Agent`, which matches the OpenCode `subagent: deny` rule.
- The path and command rules live in `claude/settings.snippet.json`. Merge its
  `permissions` block into your `.claude/settings.json`.
- The translation is approximate. Claude Code cannot restrict `github.com` to the
  `SUSE/` and `openSUSE/` paths, so the snippet allows the whole domain. Review
  the snippet before you rely on it.

When you change `agents/suse-techwriter.md`, update the Claude port to match.

### Using a skill directly

Skills appear automatically when relevant, and any model can load one by ID. To
load one yourself, mention it in the prompt as `@skill-id`:

```text
@suse-best-practices-guide review everything under adoc/.
Report findings with file and line, and do not edit unless I ask.
```

```text
Use the suse-documentation-style skill on chapter 3 only. Leave the markup alone.
```

### Using the agent

Select `suse-techwriter` from the agent picker, or delegate to it:

```text
Use the suse-techwriter agent to turn my meeting notes into a DocBook chapter.
Ask me for anything you cannot derive.
```

Typical requests:

- Audit this DocBook book against SUSE product documentation rules and list
  everything that would fail a review.
- Draft a Best Practices Guide section on configuring proxies in AsciiDoc, using
  the existing guide's structure.
- Polish the language in the troubleshooting section and keep it factual.
- Why does this guide not build?

For broad rewrites, ask for a review first, then ask for fixes. Working this way
keeps the changes small and the findings easy to review.

## Repository layout

```text
.
├── AGENTS.md                     # instructions for AI agents working in this repo
├── README.md                     # this file
├── avatar.svg                    # avatar for the suse-techwriter agent
├── install.sh                    # install the agent and skills into an OpenCode config
├── agents/
│   └── suse-techwriter.md        # agent definition (OpenCode V2 frontmatter)
├── claude/
│   ├── agents/
│   │   └── suse-techwriter.md    # Claude Code port of the agent
│   └── settings.snippet.json     # Claude Code permission rules to merge
├── skills/
│   ├── suse-documentation-style/
│   │   ├── SKILL.md
│   │   └── references/
│   │       └── language-rules.md
│   ├── suse-best-practices-guide/
│   │   ├── SKILL.md
│   │   ├── references/
│   │   │   ├── asciidoc-conventions.md
│   │   │   ├── asciidoc-element-examples.md
│   │   │   ├── dc-and-docinfo.md
│   │   │   └── naming-conventions.md
│   │   └── scripts/
│   │       └── check-adoc.py
│   ├── suse-product-documentation/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── docbook-conventions.md
│   │       ├── element-examples.md
│   │       └── naming-conventions.md
│   └── suse-daps/
│       ├── SKILL.md
│       ├── references/
│       │   └── container.md
│       └── scripts/
│           ├── build-guide.sh
│           └── daps-container.sh
└── .opencode/
    ├── agents -> ../agents
    └── skills -> ../skills
```

## Adding or changing a skill

- One directory per skill under `skills/`. The directory name is the skill ID.
- Frontmatter is optional, but add a clear `description`: skills without one are
  not advertised to the model. `name` is only a display label. The ID comes from
  the directory. State what the skill does and which companion skill covers the
  other formats.
- Put copy-ready markup in `references/*-element-examples.md`, the full rule
  set in `references/*-conventions.md`, and keep `SKILL.md` free of long code
  blocks.
- Keep the ownership boundaries intact: format skills own layout, structure, and
  markup. `suse-documentation-style` owns language. `suse-daps` owns toolchain
  execution. Name the companion skill wherever the boundary matters.
- Update `AGENTS.md` and this README when you add or rename a component.

## Notes

- These skills review documents. They do not replace a human sign-off, a real
  DAPS build, or the style guide itself.
- The language skill is format-agnostic by design. If you need markup edits, use
  the matching format skill.
- When a skill and this README disagree, the skill wins. When a project's own
  `AGENTS.md` or DC file disagrees with either one, the project wins.
