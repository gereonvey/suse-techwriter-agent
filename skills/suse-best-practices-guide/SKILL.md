---
name: suse-best-practices-guide
description: Validates the directory layout, file structure, and AsciiDoc syntax of a SUSE Best Practices Guide (an AsciiDoc article built with DAPS). Use before final review to check DC files, adoc/ sources, includes, images, metadata, and markup. For DocBook books and articles, use suse-product-documentation instead. Use suse-daps to validate and build, on the host or in the toolchain container. Defers all language and tone checks to the suse-documentation-style skill.
---

# SUSE Best Practices Guide: Layout, Structure, and AsciiDoc Check

This skill reviews a SUSE Best Practices Guide for **how it is built**, not how
it reads. SUSE Best Practices Guides are AsciiDoc articles built with DAPS. This
skill checks three things:

1. **Directory layout**: where the source, images, and translations live.
2. **File structure**: the document config (DC) file, root document, includes,
   metadata, and required document parts.
3. **AsciiDoc syntax**: correct, minimally sufficient markup for each content
   type.

It does **not** review language, grammar, tone, or terminology. Hand every
language issue to the `suse-documentation-style` skill. When the two overlap (for
example, whether a heading is capitalized), this skill judges only whether the
markup is correct and leaves the wording to that skill.

## Choose the right format and skill

| You are writing | Format | Use this skill |
| --- | --- | --- |
| A **Best Practices** paper or other short AsciiDoc article | AsciiDoc | **suse-best-practices-guide** (this skill) |
| Product documentation in DocBook: books, guides, release notes, and Smart Docs assemblies | DocBook | `suse-product-documentation` |
| Any text, in any format, for language, grammar, tone, and terminology | Format-agnostic | `suse-documentation-style` |
| Validation and build with DAPS, including the toolchain container | DocBook or AsciiDoc | `suse-daps` |

Rule of thumb: **match the format and toolchain the project already uses**; length
alone does not decide. **AsciiDoc Best Practices → this skill**; **DocBook project
→ `suse-product-documentation`**; **words, not markup →
`suse-documentation-style`**; **running DAPS → `suse-daps`**. Run this skill
before the language skill, and re-run it if a language fix changes a heading,
title, or link text.

## How to run a review

1. Locate the guide's DC file and read it first. It tells you the root document
   and any profiling settings.
2. Read the root document and its `<name>-docinfo.xml` together. The title,
   abstract, product names, and revision history must agree between them.
3. Build the guide with the project's CI check or `daps -d DC-SBP-<name> html`.
   An AsciiDoc build depends on `ADOC_POST="yes"` in the DC file. If the build
   fails, report the build error first and stop. Use the `suse-daps` skill for
   the command itself; it covers a host installation, the toolchain container,
   and CI reproduction.
4. Walk the directory checklist, then the file-structure checklist, then the
   AsciiDoc syntax checklist below.
5. Classify each finding as an **error** (blocks a clean build or breaks a
   convention), a **warning** (works, but deviates from SUSE practice), or a
   **suggestion** (optional improvement).
6. For every finding, give the file path, the location, the rule, and a concrete
   corrected snippet.
7. Move any language, wording, or tone observation to a separate list labeled
   *For suse-documentation-style*. Do not fix language here.
8. For the full rule set, load `references/asciidoc-conventions.md`. For
   copy-ready markup, load `references/asciidoc-element-examples.md`. For the DC
   file and `docinfo.xml`, load `references/dc-and-docinfo.md`. For file,
   directory, and identifier names, load `references/naming-conventions.md`.

## Scripts

The skill ships `scripts/check-adoc.py`, a quick structural check for the
conventions in this skill. Resolve its path against this skill's base directory
and run it from the documentation repository root as a single, unchained command
(do not pipe to `head` or `tail`, or append `; echo`):

```sh
python3 "<skill-base-dir>/scripts/check-adoc.py"
```

The script checks code-block line length, heading depth, empty table cells,
identifiers, cross-references, docinfo metadata, the abstract, the disclaimer,
and the revision-history ID. It reports findings as `path:line: rule: fix` and
exits non-zero when it finds a problem. It does not replace the full checklist in
this skill or the DAPS build in `suse-daps`.

## Directory layout

A Best Practices guide uses the standard DAPS layout. In the
`SUSE/suse-best-practices` repository, many guides share a common tree; each
guide is identified by its own `DC-*` file at the repository root.

```text
suse-best-practices/
├── DC-SBP-<name>              # one document config file per guide (required)
├── adoc/
│   ├── <name>.adoc            # AsciiDoc content, including the root document
│   └── <name>-docinfo.xml     # title page and document metadata (when used)
├── images/
│   └── src/
│       └── <format>/          # source images grouped by format, e.g. png/
├── l10n/                      # translation files (.po), normally generated
├── attic/                     # archived, unmaintained material
├── .github/workflows/         # CI validation and build
└── ...
```

Check the following:

- Each guide has exactly one `DC-*` document config file, at the repository
  root and without an extension. New Best Practices guides use `DC-SBP-*`.
- All AsciiDoc sources live under `adoc/` and end in `.adoc`.
- An AsciiDoc root has no `MAIN-` prefix; that prefix marks legacy DocBook
  `MAIN-*.xml` files.
- The docinfo file is named after the root document:
  `<name>.adoc` pairs with `<name>-docinfo.xml`.
- Section and snippet files, where a guide is split, normally repeat the root
  base as their prefix; shared files use `common_`.
- Images live under `images/src/<format>/`. The 23 legacy SVGs directly in
  `images/src/` are warnings, not the pattern to copy.
- Translations live under `l10n/<lang>/`; do not hand-edit generated `.po` files.
- Archived, unmaintained material is moved to `attic/`, not left in `adoc/`.
- Content is not duplicated between `xml/` (legacy DocBook) and `adoc/`; the
  guide is authored in AsciiDoc.

Full naming rules, including DC, image, and identifier names:
[naming conventions](references/naming-conventions.md).

## File structure

A Best Practices Guide is a **small document, so its structure is that of an
article**, not a full book.

### File and directory names

- Use hyphens as the separator in new names; no spaces, underscores, or mixed
  case.
- Name the root `<Topic>-<Product>-<Version>.adoc` and the docinfo
  `<same base>-docinfo.xml`.
- Prefix every section and snippet with the root base; name shared fragments
  `common_<purpose>.adoc`.
- Name images `<topic>-<subject>[-<number>].<format>` in lowercase, under
  `images/src/<format>/`.
- Derive one lowercase slug from the file name and use it for both the article
  anchor `[#art-<slug>]` and the `xml:id` of the revision history,
  `rh-art-<slug>`.

Full rules, including DC file names and the variant pattern:
[naming conventions](references/naming-conventions.md).

### Document config (DC) file

- The DC file defines `MAIN=`, pointing to the root `.adoc` file inside
  `adoc/`, without the `adoc/` path prefix.
- Set `ADOC_TYPE="article"`; a Best Practices guide is an article.
- For an AsciiDoc build, set `ADOC_POST="yes"`; without it the build is wrong.
- Keep the SBP settings `ROLE="sbp"`, `STYLEROOT`, `FALLBACK_STYLEROOT`,
  `XSLTPARAM="--stringparam publishing.series=sbp"`, and
  `DOCBOOK5_RNG_URI`.
- Put AsciiDoc attribute overrides in `ADOC_ATTRIBUTES` (`--attribute os=sles`
  and so on), one DC file per variant.
- Never leave `MAIN=` pointing at a `.xml` file for an AsciiDoc guide, or at a
  file that does not exist.
- Do not also set `:doctype:` in the source; `ADOC_TYPE` overrides it.
- Flag stale profiler values that no longer match the content.

Snippet: [document config file](references/asciidoc-element-examples.md#document-config-dc-file).
Full reference: [DC file and docinfo.xml](references/dc-and-docinfo.md).

### Root document and includes

- The root document (`MAIN`) contains the document header (title and
  attributes), the abstract, and the article body. A guide normally lives in
  this single file.
- Declare `:docinfo:` when the guide has a `<name>-docinfo.xml`, and give the
  article an `[#art-...]` ID anchor before the title.
- Splitting the body into one file per top-level section is **optional**. Split
  only when one of these applies:
  - the user asks for a split;
  - the guide is very long and complex;
  - the guide already uses a multi-file layout;
  - the guide must include sections from other guides, to reuse them and keep a
    single source of truth.

  In those cases, pull each section in with `include::<file>.adoc[]`. Otherwise
  keep the sections inline in the root document.
- Keep include paths correct and relative to the including file.
- Do not leave an unused or commented-out include that points at a missing file.

Snippets: [document header and attributes](references/asciidoc-element-examples.md#document-header-and-attributes),
[root document template](references/asciidoc-element-examples.md#root-document-template).

### Required document parts (article)

In order:

1. **Document title**: the article title, without a product version number.
2. **Abstract**: 40–80 words, a factual "answer nugget"; no images, examples,
   or procedures. When the guide has a `docinfo.xml`, write the abstract in its
   `<abstract>` element instead of the AsciiDoc body.
3. **Introduction**: directly after the abstract, not in its own section.
4. **Sections**: one per major topic or task, nested no deeper than level 3.
5. *(optional)* **Glossary**.
6. **More information**: a final section that collects external links.
7. *(optional)* **Appendixes**.

Additional rules:

- For a Best Practices guide with five or fewer contributors, all from outside
  the documentation team, credit the contributors on the title page instead of
  in a Contributors appendix. In `docinfo.xml`, the title page credits live in
  `<authorgroup>`.
- Keep the revision information in one place: the `<revhistory>` element of
  `docinfo.xml` when the guide has one, otherwise `:revdate:` in the document
  header. Update the date when the content changes in a way readers should know
  about. Do not bump it for typos or formatting.

Snippet: [complete minimal guide](references/asciidoc-element-examples.md#complete-minimal-guide).

### Metadata

- Provide a document title and an SEO description.
- Title: 29–55 characters.
- Meta description: 120–155 characters, a single sentence.
- Store product name and version in attributes, not hard-coded in prose.
- Put title-page and document metadata in `<name>-docinfo.xml` when the guide
  uses one. Keep the file name aligned with the root document, and keep its
  content consistent with the document header.

### docinfo.xml

- Activate the file with `:docinfo:` in the attribute block of the root
  document. Without it the file is ignored, and the title page is incomplete.
- Treat the file as a DocBook **info fragment**: several top-level elements and
  no single root element. Do not wrap it, and do not check it on its own with
  `xmllint`.
- Provide, in order: `dm:docmanager` with the bug tracker, `meta` for `series`,
  `category`, `task`, `title`, `description`, `social-descr`, `productname`,
  and `platform`, then `authorgroup`, the SUSE logo in `cover`, `revhistory`,
  and `abstract`.
- Use exactly one `category` and at most three `task` phrases from the
  controlled lists.
- Give `<revhistory>` the ID `rh-` plus the `[#art-...]` anchor of the root
  document, and list the newest revision first.
- Put the 40–80 word abstract and the mandatory Best Practices disclaimer in
  `<abstract>`, not in the AsciiDoc body.
- Keep `productname` and `platform` lists consistent, with versions.

Snippet: [docinfo.xml](references/asciidoc-element-examples.md#docinfoxml).
Full reference: [DC file and docinfo.xml](references/dc-and-docinfo.md).

## AsciiDoc syntax

Use only formatting supported by the Asciidoctor toolchain. Ignore syntax that
exists only in the legacy `asciidoc` (Python) tool. Copy-ready markup for every
element is in `references/asciidoc-element-examples.md`; the rules below state
what the markup must do.

### Whitespace and line discipline

- Write one sentence per line. Do not hard-wrap prose at a fixed column.
- Put a blank line between paragraphs and between all block elements.
- Put three blank lines before a heading.
- Do not insert hard line breaks inside a sentence.

### Document header and attributes

- Start the root document with the `:docinfo:` attribute when the guide has a
  docinfo file, then the article ID anchor, then the attribute block, then the
  level-0 title (`= Title`).
- Set the document type to `article` in the DC file with `ADOC_TYPE="article"`.
  Do not set `:doctype:` here; the DC setting overrides it.
- Set `:toc:` when the guide needs a table of contents.
- Define reusable values (product name, version, prompt) as attributes and
  reference them as `{name}`.
- In verbatim blocks, attributes are not expanded unless the block header adds
  `subs="+attributes"`.

Snippet: [document header and attributes](references/asciidoc-element-examples.md#document-header-and-attributes).

### Sections

- Use `=` for the document title and `==` through `====` for sections.
- Do not go deeper than level 3 (`====`). Restructure instead.
- Begin every section with at least one introductory paragraph.
- Do not create a lone subsection (a single section under its parent).
- Keep one heading pattern per chapter. Wording and capitalization are language
  concerns; use `suse-documentation-style` for them.

Snippet: [sections](references/asciidoc-element-examples.md#sections).

### Lists

- Itemized list: `* item` (nested with `**`, `***`).
- Ordered list: `. item` (nested with `..`, `...`).
- Variable list: `Term:: definition`.
- Introduce every list in the text and give it at least two items.
- Keep list items parallel. Either all items are sentences or all are
  fragments, not a mix.
- Do not nest lists more than three levels deep.
- Add a title and identifier only when the list is referenced.

Snippet: [lists](references/asciidoc-element-examples.md#lists).

### Procedures

- Mark a step list as a procedure with `[.procedure]` on the line above the
  list.
- Use an ordered list for steps; nest sub-steps with extra dots.
- To place a block such as code inside a step, continue the step with `+`.
- Keep each step to a single action, in the imperative mood.

Snippet: [procedures](references/asciidoc-element-examples.md#procedures).

### Admonitions

- Use only `[NOTE]`, `[TIP]`, `[IMPORTANT]`, and `[WARNING]`, each delimited by
  `====`.
- Give every admonition a title stated on the line before the block.
- Put a warning **before** the action it protects against.
- State concrete consequences; do not write vague cautions.
- Put only information in notes and tips, never an instruction or a requirement.
- Avoid more than one admonition per page of PDF output.

Snippet: [admonitions](references/asciidoc-element-examples.md#admonitions).

### Code, commands, and verbatim blocks

- Put multi-line commands and their output, and code or configuration examples,
  in a verbatim block using `----` and a `[source]` (or `[source,bash]`,
  `[source,yaml]`, …) header.
- Keep lines in a verbatim block to 80 characters or fewer.
- Prefix shell commands with a prompt: `>` for a regular user, `#` for root.
  Prefer `sudo` over a root prompt where possible.
- Use backticks for inline commands, options, file names, and variable names.
- Split long commands with ` \` at the end of all but the last line.

Snippet: [code, commands, and verbatim blocks](references/asciidoc-element-examples.md#code-commands-and-verbatim-blocks).

### Cross-references and identifiers

- Reference internal targets with `<<id>>`.
- Give every part, chapter, section, figure, table, example, and referenced
  procedure an identifier using `[#id]`.
- Use only lowercase letters, digits, and hyphens in an identifier; no `_` or
  `.`.
- Compose identifiers as `prefix-chapter-element` and use the standard prefixes:
  `fig-` (figure), `tab-` (table), `ex-` (example), `pro-` (procedure),
  `st-` (procedure step), `co-` (callout), `il-`/`ol-`/`li-`/`dl-` (lists).
- Do not put a cross-reference in a title, and do not reference an untitled
  element without a custom label.
- Do not prefix a cross-reference with words such as "chapter" or "figure"; the
  labels are generated.

Snippet: [cross-references and identifiers](references/asciidoc-element-examples.md#cross-references-and-identifiers).

### Links

- Bare URLs are converted to links automatically; use
  `https://example.com[Title]` for a custom title.
- Link to credible sources; avoid competitors, clickbait, and third-party URL
  shorteners such as bit.ly.
- Link to SUSE documentation as `documentation.suse.com/...` using `html`, not
  `single-html`.
- Collect links in the final *More information* section.

Snippet: [links](references/asciidoc-element-examples.md#links).

### Images and figures

- Insert an image with the macro: `image::<file>.png[<alt text>,<width>]`.
- Give every figure an identifier, a title, alt text, and a width. For alt-text
  wording, use `suse-documentation-style`.
- Use lowercase ASCII file names; hyphens are the common separator.
- Reference images from `images/src/<format>/`.

Snippet: [figures and images](references/asciidoc-element-examples.md#figures-and-images).

### Tables

- Build a table with `|===` delimiters and a `[cols="…", options="header"]`
  header.
- Give every table a title and, when referenced, an identifier.
- Prefer more rows than columns; keep cells short.
- Never leave a cell empty. For the wording of placeholder values, use
  `suse-documentation-style`.

Snippet: [tables](references/asciidoc-element-examples.md#tables).

### Keys and user interface items

- Keys: `kbd:[Ctrl+S]`, `kbd:[Print Screen]`.
- Buttons: `btn:[OK]`.
- Menus: `menu:File[Save]`, and `menu:View[Zoom > Reset]` for nested menus.

Snippet: [keys and user interface items](references/asciidoc-element-examples.md#keys-and-user-interface-items).

### Question and answer (troubleshooting)

- Mark a troubleshooting block with `[qanda]`.
- End every question with a `?`.
- If an answer needs more than three paragraphs, link out with a
  cross-reference.

Snippet: [question and answer](references/asciidoc-element-examples.md#question-and-answer).

### Glossaries

- Mark a glossary with `[glossary]`.
- Define terms in their infinitive (verbs) or singular (nouns) form.
- For definition wording, use `suse-documentation-style`.

Snippet: [glossaries](references/asciidoc-element-examples.md#glossaries).

### Callouts

- Annotate a verbatim block with `<1>`, `<2>`, … directly after the part to
  annotate.
- Explain each callout below the block with `<1> Text`.
- Use no more than ten callouts per example.

Snippet: [callouts](references/asciidoc-element-examples.md#callouts).

### Includes and entities

- Pull shared content and attribute/entity files in with `include::file[]`.
  Shared material is always by reference; splitting the guide's own sections
  into files is optional (see
  [Root document and includes](#root-document-and-includes)).
- Keep the shared entity files (product names, prompts) in one place and
  reference them, rather than repeating literals.
- Do not leave an include that points at a missing file.

Snippet: [includes and entities](references/asciidoc-element-examples.md#includes-and-entities).

### Comments

- Use `//` for a line comment and a `////` delimited block for a longer comment.
- Keep editorial notes out of the rendered output; a comment must never contain
  content the reader needs.
- Remove a stale comment rather than leaving it in place.

Snippet: [comments](references/asciidoc-element-examples.md#comments).

### Profiling (when used)

- Introduce the guide's own content unchanged; wrap only variant content in
  `ifeval::["{os}" == "…"]` … `endif::[]`.
- Drive the variant selection from the DC file via `ADOC_ATTRIBUTES`.
- Use the documented profiling attributes (`:os:`, `:arch:`, `:condition:`); do
  not invent new ones.

Snippet: [profiling](references/asciidoc-element-examples.md#profiling).

## Review output format

Report findings in this order:

1. **Errors**: missing DC file or `MAIN` target, a failed `daps` build, broken
   includes, images not under `images/src/`, invalid or deeper-than-level-3
   sectioning, malformed AsciiDoc, missing required document parts, a docinfo
   file that is not activated or not aligned with the root document, a
   `revhistory` ID that does not match the article ID, a missing disclaimer,
   section files without the guide-name prefix in a split guide, identifiers
   outside `[a-z0-9-]`.
2. **Warnings**: convention deviations, such as missing identifiers or titles
   on referenced elements, non-standard DC settings, admonition misuse,
   metadata out of range, deep list nesting, a DC name that is hard to relate
   to its root, mixed separators, legacy capitalized image names.
3. **Suggestions**: optional improvements that are not rule violations.
4. **For suse-documentation-style**: any language, wording, tone, or
   terminology observation, listed separately and not fixed here.

If the document is in fact a DocBook book or a DocBook article, stop and route it
to `suse-product-documentation` instead.

For each finding, give:

- **File and location:** path and section or line.
- **Rule:** the layout, structure, or syntax rule that is violated.
- **Fix:** a concrete corrected snippet or the exact change required.

Close with a short statement of whether the guide is structurally ready to
build, and list any language items that must be routed to the
`suse-documentation-style` skill.

## Scope

This skill covers **directory layout, file structure, and AsciiDoc syntax** for
SUSE Best Practices Guides and other short AsciiDoc articles only. It does not
judge language. For language, grammar, tone, and terminology, use the
`suse-documentation-style` skill. For product documentation in DocBook, including
books, guides, release notes, and Smart Docs assemblies, use the
`suse-product-documentation` skill instead. To validate or build a guide,
including in the DAPS toolchain container, use the `suse-daps` skill. For the
authoritative source on markup and document structure, consult
[documentation.suse.com/style](https://documentation.suse.com/style) (AsciiDoc
edition, chapters 5, 8, and 9).

## Reference

- `scripts/check-adoc.py`: the structural checker described in [Scripts](#scripts).
- `references/asciidoc-conventions.md` contains the full rule set for layout,
  structure, and markup.
- `references/asciidoc-element-examples.md` contains copy-ready AsciiDoc markup
  for every element.
- `references/dc-and-docinfo.md` contains the full rule set for the DC file and
  `docinfo.xml`, including metadata limits and the revision history ID.
- `references/naming-conventions.md` contains the file, directory, image, and
  identifier naming rules, with the observed repository styles.
- Validation and builds, on the host or in the container: the `suse-daps` skill.
- SUSE Documentation Style Guide (AsciiDoc):
  [documentation.suse.com/style](https://documentation.suse.com/style).
- File and directory naming conventions:
  [SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md).
