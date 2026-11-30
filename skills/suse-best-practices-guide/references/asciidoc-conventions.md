# AsciiDoc Conventions for SUSE Best Practices Guides (Rules Reference)

This file expands the syntax rules in `SKILL.md`. It covers directory layout,
file structure, and AsciiDoc markup only. For language and tone, use the
`suse-documentation-style` skill. Authoritative source: the
[AsciiDoc edition of the SUSE Documentation Style Guide](https://documentation.suse.com/style),
chapters 5 (outline), 8 (structure and markup), and 9 (managing documents).

Copy-ready markup for every element below is in
[`asciidoc-element-examples.md`](asciidoc-element-examples.md). This file states
the rules; that file shows the markup. The DC file and `docinfo.xml` have their
own reference in [`dc-and-docinfo.md`](dc-and-docinfo.md). File, directory,
image, and identifier names are in
[`naming-conventions.md`](naming-conventions.md).

## Directory and file layout

```text
suse-best-practices/
├── DC-SBP-<name>              # document config file, one per guide
├── adoc/
│   ├── <name>.adoc            # root document referenced by MAIN= in the DC file
│   ├── <section>.adoc         # optional: one file per top-level section
│   └── <name>-docinfo.xml     # title page and metadata
├── images/
│   └── src/
│       └── png/               # source images, grouped by format
├── l10n/                      # generated translation files
├── attic/                     # archived, unmaintained material
└── .github/workflows/         # CI validation and build
```

- One `DC-*` file per guide (`DC-SBP-*` for a new Best Practices guide); its
  `MAIN=` value must name an existing `.adoc` file.
- The docinfo file is named after the root document: `<name>.adoc` pairs with
  `<name>-docinfo.xml`.
- All source under `adoc/`; all source images under `images/src/<format>/`.
- A guide normally consists of its root document alone. `<section>.adoc` files
  exist only when the guide is split; see [Root document](#root-document).
- Do not hand-edit files under `l10n/`.
- Move retired material to `attic/`; do not leave it in `adoc/`.

Full file and directory names:
[`naming-conventions.md`](naming-conventions.md).

## Document config (DC) file

- `MAIN=` must name an existing `.adoc` file inside `adoc/`, without the
  `adoc/` path prefix. Flag a `.xml` target for an AsciiDoc guide as an error.
- Set `ADOC_TYPE="article"`; a Best Practices guide is an article, and
  `ADOC_TYPE` overrides `:doctype:` in the source.
- Set `ADOC_POST="yes"`; without it the AsciiDoc build is wrong.
- Keep the SBP settings `ROLE="sbp"`, `STYLEROOT`,
  `FALLBACK_STYLEROOT`, `XSLTPARAM="--stringparam publishing.series=sbp"`, and
  `DOCBOOK5_RNG_URI`.
- Put attribute overrides in `ADOC_ATTRIBUTES`; flag stale profiler values that
  no longer match the content.
- Create one DC file per variant when the guide is profiled.
- Set `ROOTID` only together with a matching `[#art-...]` anchor in the root
  document.

Build with `daps -d DC-SBP-<name> html`, or run the project CI check. A failed
build is the first finding to report.

Snippet: [document config file](asciidoc-element-examples.md#document-config-dc-file).
Full reference: [`dc-and-docinfo.md`](dc-and-docinfo.md).

## Root document

- The root document carries the article ID anchor, the attribute block, the
  level-0 title, the abstract, and the body, in that order. The body is either
  inline sections or, for a split guide, `include::` directives.
- Declare `:docinfo:` when the guide has a `<name>-docinfo.xml`; the file is
  ignored without it.
- Give the article an ID anchor, `[#art-...]`, before the title. It is the base
  for the `revhistory` ID in `docinfo.xml`.
- Splitting the body into section files is optional. Split only when the user
  asks, when the guide is very long and complex, when the guide already uses a
  multi-file layout, or when sections from other guides must be included to
  reuse them and keep a single source of truth. In those cases, pull each
  top-level section in with `include::<file>.adoc[]`.
- Keep include paths relative to the including file and pointing at real files.
- Never leave an unused or commented-out include that points at a missing file.
- Do not set `:doctype:`; select the type with `ADOC_TYPE` in the DC file.
- Set `:revdate:` only when the guide has no `docinfo.xml`; otherwise the
  revision date lives in the docinfo `revhistory`. Add `:toc:` only when the
  guide needs one.

Snippets: [document header and attributes](asciidoc-element-examples.md#document-header-and-attributes),
[root document template](asciidoc-element-examples.md#root-document-template).
DC file and docinfo rules: [`dc-and-docinfo.md`](dc-and-docinfo.md).

## Title page and metadata (docinfo.xml)

- Activate the file with `:docinfo:` in the root document. Name it after the
  root document: `<name>.adoc` pairs with `<name>-docinfo.xml`.
- Treat it as a DocBook info fragment with several top-level elements and no
  single root element. Do not wrap it and do not validate it on its own.
- Provide the bug tracker, the `series`, `category`, `task`, `title`,
  `description`, `social-descr`, `productname`, and `platform` metadata, the
  `authorgroup`, the SUSE logo in `cover`, the `revhistory`, and the `abstract`.
- Use exactly one `category` and no more than three `task` phrases from the
  controlled lists.
- Give `<revhistory>` the ID `rh-` plus the article ID anchor of the root
  document, and list the newest revision first.
- Put the abstract and the mandatory Best Practices disclaimer in `<abstract>`,
  not in the AsciiDoc body.
- Limits: title 29–55 characters, description 120–155 characters,
  `social-descr` at most 55 characters.
- Keep `productname` and `platform` consistent and versioned.

Snippet: [docinfo.xml](asciidoc-element-examples.md#docinfoxml).
Full reference: [`dc-and-docinfo.md`](dc-and-docinfo.md).

## Sections

- Level 0 (`=`) is the document title; sections use `==` through `====`.
- Maximum depth is level 3 (`====`). Restructure instead of going deeper.
- Provide at least one introductory paragraph directly under each heading.
- Never create a lone subsection (a single section under its parent).
- Keep one heading pattern per chapter. Wording and capitalization belong to
  `suse-documentation-style`.

Snippet: [sections](asciidoc-element-examples.md#sections).

## Lists

- Itemized: `* item`, nested with `**` and `***`. Ordered: `. item`, nested with
  `..` and `...`. Variable: `Term:: definition`.
- Introduce every list; use at least two items.
- Keep items parallel: all complete sentences with periods, or all fragments
  without, never a mix.
- Do not nest more than three levels deep.
- Add a title and identifier only when the list is referenced.

Snippet: [lists](asciidoc-element-examples.md#lists).

## Procedures

- Mark a step list as a procedure with `[.procedure]` on the line above the list.
- Use an ordered list for steps; nest sub-steps with extra dots.
- Continue a step after an embedded block with `+`.
- Keep each step to a single action, in the imperative mood.

Snippet: [procedures](asciidoc-element-examples.md#procedures).

## Admonitions

- Types: `[NOTE]`, `[TIP]`, `[IMPORTANT]`, `[WARNING]`, each delimited by `====`.
- Give every admonition a title on the line before the block.
- Put a warning before the action it protects against.
- State concrete consequences; avoid vague cautions.
- Notes and tips carry information only, never an instruction or a requirement.
- Avoid more than one admonition per page of PDF output.

Snippet: [admonitions](asciidoc-element-examples.md#admonitions).

## Code, commands, and verbatim blocks

- Use `[source]` or `[source,<language>]` with a `----` delimited block.
- Supported languages include `bash`, `yaml`, `json`, `xml`, `html`, `sql`,
  `python`, `javascript`, `diff`, `ini`, `makefile`, and `dockerfile`.
- Keep block lines to 80 characters or fewer.
- Attributes are not expanded in verbatim blocks unless the header adds
  `subs="+attributes"`.
- Prefix shell commands with `>` for a regular user and `#` for root; prefer
  `sudo` over a root prompt.
- Use backticks for inline commands, options, file names, and variable names.
- Split long commands with ` \` at the end of all but the last line.

Snippet: [code, commands, and verbatim blocks](asciidoc-element-examples.md#code-commands-and-verbatim-blocks).

## Cross-references and identifiers

- Reference internal targets with `<<id>>`.
- Give every section, figure, table, example, and referenced procedure an
  identifier with `[#id]`.
- Identifiers use only `[a-z0-9-]`; never `_` or `.`.
- Compose as `prefix-chapter-element`, for example `fig-install-yast-language`.
- Standard prefixes: `fig-` (figure), `tab-` (table), `ex-` (example), `pro-`
  (procedure), `st-` (step), `co-` (callout), `il-`/`ol-`/`li-`/`dl-` (lists).
  Chapter, section, part, appendix, preface, and glossary take no prefix.
- Do not put a cross-reference in a title, and do not reference an untitled
  element without a custom label.
- Do not add words such as "chapter" or "figure" to a cross-reference; labels are
  generated.

Snippet: [cross-references and identifiers](asciidoc-element-examples.md#cross-references-and-identifiers).
Naming and the article and revision-history IDs:
[`naming-conventions.md`](naming-conventions.md#identifier-chain).

## Links

- Bare URLs become links automatically; use `https://example.com[Title]` for a
  custom title.
- Avoid competitors, clickbait, and third-party shorteners such as `bit.ly`.
- Link to SUSE documentation as `documentation.suse.com/...` with `html`, not
  `single-html`.
- Collect links in the final *More information* section.

Snippet: [links](asciidoc-element-examples.md#links).

## Figures and images

- Insert an image with `image::<file>.png[<alt text>,<width>]`.
- Always provide an identifier, a title, alt text, and a width. For alt-text
  wording, use `suse-documentation-style`.
- Use lowercase ASCII file names; hyphens are the common separator.
- Reference images from `images/src/<format>/`.
- Prefer a verbatim block over a screenshot of terminal output.

Full naming rules: [`naming-conventions.md`](naming-conventions.md).

Snippet: [figures and images](asciidoc-element-examples.md#figures-and-images).

## Tables

- Build a table with `|===` delimiters and a `[cols="…", options="header"]`
  header.
- Give every table a title and, when referenced, an identifier.
- Prefer more rows than columns; keep cells short.
- Never leave a cell empty. For the wording of placeholder values, use
  `suse-documentation-style`.

Snippet: [tables](asciidoc-element-examples.md#tables).

## Keys and user interface items

- Keys: `kbd:[Ctrl+S]`, `kbd:[Print Screen]`.
- Buttons: `btn:[OK]`.
- Menus: `menu:File[Save]`, and `menu:View[Zoom > Reset]` for nested menus.

Snippet: [keys and user interface items](asciidoc-element-examples.md#keys-and-user-interface-items).

## Question and answer (troubleshooting)

- Mark a troubleshooting block with `[qanda]`.
- End every question with `?`.
- If an answer needs more than three paragraphs, add a cross-reference to a
  fuller explanation.

Snippet: [question and answer](asciidoc-element-examples.md#question-and-answer).

## Glossaries

- Mark a glossary with `[glossary]`.
- Define verbs in the infinitive and nouns in the singular; for definition
  wording, use `suse-documentation-style`.

Snippet: [glossaries](asciidoc-element-examples.md#glossaries).

## Comments

- Use `//` for a line comment and a `////` delimited block for a longer comment.
- Never put content the reader needs inside a comment.
- Remove a stale comment rather than leaving it in place.

Snippet: [comments](asciidoc-element-examples.md#comments).

## Callouts

- Place the callout marker `<1>`, `<2>`, … directly after the part to annotate.
- Explain each callout below the block as `<1> Text`.
- No more than ten callouts per example.

Snippet: [callouts](asciidoc-element-examples.md#callouts).

## Includes and entities

- Pull shared content and attribute/entity files in with `include::file[]`.
- Keep shared attribute and entity files (product names, prompts) in one place
  and reference them instead of repeating literals.
- Do not leave includes that point at missing files.

Snippet: [includes and entities](asciidoc-element-examples.md#includes-and-entities).

## Profiling (when used)

- Wrap only variant content in `ifeval::["{os}" == "…"]` … `endif::[]`; leave
  shared content unwrapped.
- Select the variant from the DC file with `ADOC_ATTRIBUTES`.
- Use the documented attributes `:os:`, `:arch:`, and `:condition:`; do not
  invent new ones.

Snippet: [profiling](asciidoc-element-examples.md#profiling).

## Whitespace summary

- One sentence per line; no fixed column wrapping.
- Blank line between paragraphs and block elements.
- Three blank lines before every heading.
- No hard line breaks inside a sentence.

## Review note

Report layout, structure, and syntax findings here. Route every language,
wording, tone, and terminology observation to the
`suse-documentation-style` skill. If the source is DocBook rather than AsciiDoc,
use the `suse-product-documentation` skill. For markup to copy, use
[`asciidoc-element-examples.md`](asciidoc-element-examples.md).
