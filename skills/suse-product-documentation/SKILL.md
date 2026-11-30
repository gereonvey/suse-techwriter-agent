---
name: suse-product-documentation
description: Validates the directory layout, file and directory naming, file structure, and DocBook/XML syntax of SUSE product documentation (DocBook books, guides, and articles, including Smart Docs assemblies, built with DAPS). Use when creating or reviewing product documentation to check DC files, MAIN and XInclude assembly, entities, images, document outline, and DocBook markup. For AsciiDoc Best Practices articles, use suse-best-practices-guide instead. Use suse-daps to validate and build, on the host or in the toolchain container. Defers all language and tone checks to the suse-documentation-style skill.
---

# SUSE Product Documentation: Layout, Structure, and DocBook Check

This skill reviews SUSE product documentation for **how it is built**, not how
it reads. SUSE product documentation is written in **DocBook** (the GeekoDoc
Relax NG schema, compatible with DocBook 5.2) and built with DAPS. This skill
checks four things:

1. **Directory layout**: where the config, sources, images, entities, and
   translations live.
2. **File and directory naming**: the DC, MAIN, source, image, and translation
   names, and the identifiers that derive from them.
3. **File structure**: the DC file, the MAIN document, XIncludes, the book
   outline, metadata, and revision information.
4. **DocBook/XML syntax**: correct, minimally sufficient markup for each content
   type, plus XML formatting.

It does **not** review language, grammar, tone, or terminology. Hand every
language issue to the `suse-documentation-style` skill. When the two overlap (for
example, heading capitalization), this skill judges only whether the markup is
correct and leaves the wording to that skill.

## Choose the right format and skill

| You are writing | Format | Use this skill |
| --- | --- | --- |
| Product documentation in DocBook: books, guides, release notes, and Smart Docs assemblies | DocBook | **suse-product-documentation** (this skill) |
| A **Best Practices** paper or other short AsciiDoc article | AsciiDoc | `suse-best-practices-guide` |
| Any text, in any format, for language, grammar, tone, and terminology | Format-agnostic | `suse-documentation-style` |
| Validation and build with DAPS, including the toolchain container | DocBook or AsciiDoc | `suse-daps` |

Rule of thumb: **match the format and toolchain the project already uses**; length
alone does not decide. **DocBook project → this skill**; **AsciiDoc Best Practices
→ `suse-best-practices-guide`**; **words, not markup →
`suse-documentation-style`**; **running DAPS → `suse-daps`**. Run this skill
before the language skill, and re-run it if a language fix changes a heading,
title, or link text.

## How to run a review

1. Locate the book's DC file and read it first. It names the MAIN document, the
   book selected by `ROOTID`, and any profiling settings.
2. Build with `daps -d DC-<bookname> validate` and then
   `daps -d DC-<bookname> html`. A failed validation or build is the first finding
   to report; stop until it is resolved. Use the `suse-daps` skill for the
   command itself; it covers a host installation, the toolchain container, and CI
   reproduction.
3. Walk the directory checklist, the naming checklist, the file-structure
   checklist, then the DocBook syntax and XML formatting checklists below.
4. Classify each finding as an **error** (breaks the build or a hard
   convention), a **warning** (builds, but deviates from SUSE practice), or a
   **suggestion** (optional improvement).
5. For every finding, give the file path, the location, the rule, and a concrete
   corrected snippet.
6. Move any language, wording, or tone observation to a separate list labeled
   *For suse-documentation-style*. Do not fix language here.
7. For the full rule set, load `references/docbook-conventions.md`. For
   copy-ready markup, load `references/element-examples.md`. For every naming
   rule and its evidence, load `references/naming-conventions.md`.

## Directory layout

Product documentation uses one of two source layouts, both built with DAPS.
Confirm paths against the book's DC file, which is the source of truth.

Classic DAPS layout:

```text
<repo>/
├── DC-<bookname>              # document config file (one per book or variant)
├── DEF-<build-set>            # optional build manifest for OBS/doc-kit
├── doc-kit.conf               # generated doc-kit manifest; do not edit
├── xml/
│   ├── MAIN.<set>.xml         # set or book root referenced by MAIN=
│   ├── book_<name>.xml        # book roots
│   ├── <prefix>_<topic>.xml   # chapters, articles, appendixes
│   ├── common_<name>.xml      # shared fragments: legal notice, conventions
│   ├── generic-entities.ent   # entities
│   ├── product-entities.ent
│   └── schemas.xml            # schema locating rules
├── images/
│   └── src/
│       └── <format>/          # png/, jpg/, svg/, dia/, originals/
├── l10n/                      # translations, normally generated
└── build/                     # generated output, not committed
```

Smart Docs layout:

```text
<repo>/
├── DC-<product>-<slug>        # one per article or structure
├── articles/<name>.asm.xml    # assemblies
├── concepts/<name>.xml        # "what is" topics
├── tasks/<name>.xml           # "how to" topics
├── references/<name>.xml      # option, table, and config references
├── glues/<name>.xml           # intro, more information, what's next
├── snippets/<name>.xml        # shared text fragments
├── common/                    # entities, legal notice, license
├── images/                    # flat image directory
└── l10n/<lang>/DC-<name>      # translated DC files and sources
```

Check the following:

- Each book or structure has a DC file at the repository root, with no file
  extension.
- Classic DocBook sources live flat under `xml/` and end in `.xml`. Smart Docs
  topics live in the directory that matches their type, and assemblies end in
  `.asm.xml`.
- Classic source images live under `images/src/<format>/`, grouped by format.
  Smart Docs images normally live flat under `images/`.
- Translations live under `l10n/`; do not hand-edit generated files.
- Generated output (`build/`) is not committed.
- Shared fragments live in `common_*.xml` in classic repositories and in
  `common/` in Smart Docs.
- Metadata is inline `<info>`. DocBook repositories do not use
  `*-docinfo.xml`; the AsciiDoc repository `doc-caasp` is the exception.

For **new, topic-oriented** product documentation, SUSE uses Smart Docs: an
assembly (`articles/<NAME>.asm.xml`) assembled from topic files under
`concepts/`, `references/`, `tasks/`, and `glues/`, with shared material in
`common/`. Name the DC file as `DC-<product token>-<slug>`. See
[`references/naming-conventions.md`](references/naming-conventions.md), the
[SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md),
and chapter 11 of the style guide.

## File and directory naming

Naming is a layout concern: a wrong name can break the build, and the DC,
MAIN, source, and identifier names must agree. The full rules and the evidence
from `SUSE/doc-sle`, `SUSE/doc-ses`, `SUSE/doc-modular`, and the other source
repositories are in
[`references/naming-conventions.md`](references/naming-conventions.md). In
brief:

- **DC file:** `DC-<product token>-<topic>[-<variant>]`, at the repository
  root, no extension; use hyphens only in a new name:
  `DC-SLES-administration`, `DC-HA-introduction`. DAPS calls it as
  `daps -d DC-<name>`.
- **MAIN:** `MAIN.<set>.xml` is the dominant classic form
  (`MAIN.SLEDS.xml`); `MAIN-<name>.xml` and `MAIN_<name>.xml` are legacy
  repository styles. In Smart Docs, `MAIN="<topic>.asm.xml"` is a bare file
  name, because `SRC_DIR="articles"` supplies the directory.
- **Sources:** classic files use lowercase names with function prefixes
  (`book_`, `art_`, `article_`, `app_`, `preface_`, `common_`) or topic
  prefixes (`adm_`, `deploy_`, `security_`, `tuning_`, `s4s_`, `bp_`). Smart
  Docs assemblies are `<topic>.asm.xml`; topics are lowercase and hyphenated,
  with tasks named by a gerund (`cockpit-creating-users.xml`).
- **Images:** lowercase, no spaces. Classic images go in
  `images/src/<format>/`; Smart Docs images go flat in `images/`.
- **Translations:** keep the source file names exactly, under the repository's
  `l10n/` layout.
- **Identifiers:** content IDs use lowercase letters, digits, and hyphens only.
  `ROOTID` selects the book inside a classic MAIN set; `STRUCTID` selects a
  structure inside a Smart Docs assembly. Resource IDs additionally start with
  `_`; revision history IDs start with `rh-`.

## File structure

### Document config (DC) file

- The DC file sets `MAIN=`, pointing to the root document. In classic DAPS this
  is a `.xml` file under the source directory, often a `<set>`; in Smart Docs it
  is a bare assembly name such as `active-directory.asm.xml`, resolved against
  `SRC_DIR="articles"`.
- `ROOTID=` must match the `xml:id` of the book or article to build **inside**
  MAIN, not necessarily the `xml:id` of MAIN's root element. DAPS uses it to
  select the subset to build from a set.
- Omit `ROOTID` when the whole MAIN document is the deliverable, as in a
  `DC-<product>-all` build. An empty value is accepted; a missing target is not.
- Smart Docs sets `SRC_DIR="articles"` and `IMG_SRC_DIR="images"`. Add
  `STRUCTID` when one assembly defines more than one structure.
- For profiling, create one DC file per variant and set the profiler values
  (`PROFOS="sles"` and so on).
- `MAIN=` must never point at a missing file, and a DocBook guide must not point
  at `.adoc` sources.

Snippet: [document config file](references/element-examples.md#document-config-dc-file).

### MAIN document and XInclude assembly

- MAIN contains the document header, the book metadata, and the XInclude
  directives that assemble the book from chapter files, in reading order. A
  classic MAIN root is a `<set>` or a `<book>`; a set XIncludes the book roots.
- Use XInclude for every chapter and for shared fragments: an `xi:include`
  element with the XInclude namespace and an `href` attribute.
- Point includes at files that exist and are well-formed.
- A fragment that is included more than once (for example a license or
  conventions section) must not contain `xml:id` attributes.
- To embed plain text (for example, the content of a `<screen>`), add
  `parse="text"` to the `<xi:include/>`.

### Book outline

For a **book**, use this structure, in order:

1. a preface
2. chapters, split into sections
3. *(optional)* a glossary
4. *(optional)* appendixes

For books with many chapters, create parts above chapters. Each chapter has:

- **Abstract**: 40–80 words; no images or examples.
- **Introduction**: directly after the abstract, not in its own section.
- **Sections**: `<sect1>`/`<sect2>`/`<sect3>`, never deeper; one introductory
  paragraph per section; no lone subsections.
- **Troubleshooting**: always named *Troubleshooting*, marked up as a
  `<qandaset>`; add `<qandadiv>` when there are more than ten problems.
- **More information**: a final section that collects external links.

For a **DocBook article**, such as a release note or a Smart Docs assembly, use
`<article>` instead of `<book>` and top-level `<section>` elements instead of
`<chapter>`. Keep the abstract, sections, troubleshooting, and *More information*
parts; add a preface or appendixes only when the project requires them.

### Structural elements

- `<part>` groups chapters in a long book; give it a `<title>` and an `xml:id`
  with no prefix, and never put a chapter directly beside a part at the same
  level.
- `<preface>` opens the book and precedes the first part or chapter.
- `<appendix>` follows the last chapter, after the glossary if one exists.
- `<abstract>` holds the chapter or article summary of 40–80 words. Put it in the
  `<info>` element of the chapter or article, not in a section.
- Every one of these elements takes a `<title>` and, when referenced, an
  `xml:id`.

### Title page, metadata, and legal notice

- Do not put the product name or version in the book title.
- Mark up product name and version with `<productname/>` and
  `<productnumber/>`; optionally add `<releaseinfo/>` for a documentation
  version.
- Include the standard copyright `<legalnotice>`. Update only the starting year.
- Give every contributor credit: add a Contributors appendix that points to the
  repository's contributors page. For small documents with five or fewer
  external contributors, credit them on the title page.

### Revision information

- Every built HTML page must carry a revision date.
- Provide a `<revhistory>` with a `<revision>` and `<date>`; update the date in
  place on significant changes only, not on typos or formatting.
- Snippet: [revision history](references/element-examples.md#revision-history).

## DocBook/XML syntax

The document uses the GeekoDoc namespace and DocBook 5.2. Use only elements and
attributes valid in GeekoDoc. Validate with DAPS before review. Copy-ready
markup for every element is in `references/element-examples.md`; the rules below
state what the markup must do.

### Document root and sections

- Use `<book>` for a book and `<article>` for an article, both in the GeekoDoc
  namespace with `version="5.2"` and a root `xml:id`.
- Use `<chapter>` for chapters and `<sect1>` through `<sect3>` for sections.
- Do not use `<sect4>` or `<sect5>`.
- Provide at least one introductory paragraph in every section.

Snippet: [chapter and sections](references/element-examples.md#chapter-and-sections),
[minimal book skeleton](references/element-examples.md#minimal-book-skeleton).

### Admonitions

- Elements: `<note>`, `<tip>`, `<important>`, `<warning>`.
- Give every admonition a `<title>`.
- Put a warning **before** the action it protects against.
- State concrete consequences; warnings and important notes explain the
  consequence first, then how to avoid it.
- Notes and tips carry information only, never an instruction.

Snippet: [admonitions](references/element-examples.md#admonitions).

### Products and application names

- Wrap product and application names in
  `<phrase role="productname">…</phrase>` to disable hyphenation.
- Use the preferred product name, not an acronym, except where space is
  limited.

Snippet: [product and application names](references/element-examples.md#product-and-application-names).

### Command-line input and output

- Use `<screen>` for multi-line input, output, and code.
- Inline elements: `<command>`, `<option>`, `<replaceable>`, `<filename>`,
  `<varname>`, `<literal>`, `<prompt>`.
- Prefer long-form options over short forms (`--non-interactive`, not `-n`).
- Prefix shell commands with a prompt; use `<prompt>&gt;&nbsp;</prompt>` for a
  regular user and `<prompt role="root">#&nbsp;</prompt>` for root. Prefer
  `sudo` over a root prompt.
- Capitalize placeholders and use underscores, not spaces:
  `<command>ls <replaceable>DIRECTORY</replaceable></command>`.
- Keep `<screen>` lines to 80 characters. Do not add blank lines at the start or
  end of a screen.

Snippet: [command-line input and output](references/element-examples.md#command-line-input-and-output).

### Callouts

- Mark a point with `<co xml:id="co-..."/>` inside a `<screen>`, then explain it
  in a `<calloutlist>` with `<callout arearefs="...">`.
- No more than ten callouts per example.

Snippet: [callouts](references/element-examples.md#callouts).

### Cross-references and identifiers

- Reference internal targets with `<xref linkend="id"/>`.
- Give every part, chapter, appendix, section, figure, table, example, glossary,
  and referenced procedure an `xml:id`.
- Use only lowercase letters, digits, and hyphens; never `_` or `.`. The one
  exception is a Smart Docs resource `xml:id`, which starts with `_`.
- Compose identifiers as `prefix-chapter-element`. Standard prefixes: `co`,
  `ex`, `fig`, `gl`, `il`, `li`, `idx`, `ol`, `pro`, `qa`, `st`, `tab`, `vl`,
  `vle`. Chapters, sections, parts, appendixes, prefaces, and glossaries take no
  prefix.
- Do not put a cross-reference in a title, and do not prefix or suffix a
  cross-reference with words such as "chapter" or "figure".

Snippet: [cross-references](references/element-examples.md#cross-references).

### Indexes

- Mark index-worthy terms with `<indexterm>` containing `<primary>`, and a
  `<secondary>` when the term needs a subentry. Never put an `<indexterm>` in a
  title, a screen, or an admonition title.
- Give an `<indexterm>` an `xml:id` with the `idx` prefix only when something
  references it; otherwise omit the ID.
- Index terms that a reader would look up, not every occurrence of a noun. Avoid
  indexing the same term in one paragraph more than once.

Snippet: [index entries](references/element-examples.md#index-entries).

### Emphasis

- Prefer language for stress. Otherwise use `<emphasis>`; add
  `role="bold"` only for genuine emphasis.

Snippet: [emphasis](references/element-examples.md#emphasis).

### Links

- Use `<link xlink:href="https://example.org/"/>`, self-closing, with the
  protocol prefix.
- Never use `<filename>` for a URL.
- Avoid third-party URL shorteners.
- Link to SUSE documentation as `documentation.suse.com/...` with `html`, not
  `single-html`.
- Collect links in the *More information* section.

Snippet: [links](references/element-examples.md#links).

### Figures

- Use `<figure xml:id="fig-...">` with `<title>`, `<mediaobject>`, and a
  `<textobject role="description">` for alt text. Avoid `<informalfigure>`. For
  alt-text wording, use `suse-documentation-style`.
- Provide `width`; use lowercase alphanumeric file names.

Snippet: [figures](references/element-examples.md#figures).

### Tables

- Use `<table>` with `<title>` and `<tgroup cols="…">`, `<thead>`, `<tbody>`,
  `<row>`, `<entry>`.
- Prefer more rows than columns; keep cells short; never leave a cell empty. For
  the wording of placeholder values, use `suse-documentation-style`.

Snippet: [tables](references/element-examples.md#tables).

### Lists

- `<itemizedlist>` for unordered items, `<orderedlist>` only for strict
  order/hierarchy, and `<variablelist>` for term/description pairs.
- Do **not** use `<orderedlist>` for sequential user actions; use `<procedure>`.
- Introduce every list; use at least two items; keep items parallel; nest no
  more than three levels.
- Add a `xml:id` only when the list has a `<title>`.

Snippet: [lists](references/element-examples.md#lists).

### Procedures

- Use `<procedure xml:id="pro-...">` with `<title>`, an intro `<para>`, and
  `<step>` elements. Add `<substeps>` for sub-steps and
  `performance="optional"` for optional steps.
- One instruction per step, imperative mood.

Snippet: [procedures](references/element-examples.md#procedures).

### Question and answer (troubleshooting)

- Use `<qandaset>` with `<qandaentry>`, `<question>`, `<answer>`. Add
  `<qandadiv>` when there are more than ten questions.
- End every question with a `?`. If an answer exceeds three paragraphs, link
  out.

Snippet: [question and answer](references/element-examples.md#question-and-answer).

### Keys and user interface items

- Keys: `<keycap>`; combinations use `<keycombo>` around multiple `<keycap>`.
  For named keys, use the self-closing `function` attribute
  (`<keycap function="control"/>`).
- UI: `<guimenu>` for a single item; `<menuchoice>` around multiple
  `<guimenu>` elements for nested menus.

Snippet: [keys and user interface items](references/element-examples.md#keys-and-user-interface-items).

### Glossaries

- Use `<glossary>` with `<glossentry>`, `<glossterm>`, `<glossdef>`.
- Use `<glossdiv>` to group terms, `<glosssee>`/`<glossseealso>` to link entries,
  and `<glosslist>` for automatic alphabetical ordering.
- Define verbs in the infinitive and nouns in the singular; for definition
  wording, use `suse-documentation-style`.

Snippet: [glossaries](references/element-examples.md#glossaries).

### Profiling

- Add profiler attributes (`os`, `arch`, `condition`) to the elements that
  vary; separate multiple values with a semicolon.
- Drive the selection from the DC file (`PROFOS`, and so on).
- Leave shared content without profiler attributes.

Snippet: [profiling](references/element-examples.md#profiling).

### Remarks and comments

- Use `<remark>` for editorial notes, inside a section, starting with the
  user name and date.
- Assign a `role` of `structure`, `language`, `needinfo`, or `trans`.
- Use XML comments `<!-- … -->` for internal notes; never let a comment contain
  `--` (use `-/-`).

Snippet: [remarks, comments, entities, and includes](references/element-examples.md#remarks-comments-entities-and-includes).

### Entities

- Use the official entities from `generic-entities.ent` and
  `product-entities.ent`/`entity-decl.ent`; do not hard-code product names.
- Include the entity file from the header.
- To capitalize an entity at the start of a phrase, wrap it in
  `<phrase role="style:sentencecase">…</phrase>`; never do this inside
  `<command>` or `<systemitem>`.

Snippet: [remarks, comments, entities, and includes](references/element-examples.md#remarks-comments-entities-and-includes).

## XML formatting

- Use UTF-8 and Unix (LF) line endings.
- Limit lines to 100 characters, except for unbreakable output, input, or URIs.
- Indent with **two spaces** per level; never use tabs or trailing whitespace.
- Put block elements on their own lines at the correct indentation.
- Keep inline elements inline, with no added newlines or indentation.
- Do not indent a multi-line `<screen>`; indentation is reproduced verbatim.
- Put XML comments at the document indentation, on their own line where
  feasible.

## Review output format

Report findings in this order:

1. **Errors**: missing DC file or `MAIN` target, a DC file with an extension, a
   `ROOTID` or `STRUCTID` with no matching `xml:id`, a failed `daps validate` or
   build, broken XIncludes, invalid GeekoDoc, images outside the repository's
   image layout, `<sect4>`/`<sect5>`, missing required book or article parts,
   malformed XML, a DEF line that names a missing DC.
2. **Warnings**: convention deviations, such as missing `xml:id` or title on
   referenced elements, non-standard DC settings, mixed separators in a new
   name, a legacy `MAIN-`/`MAIN_` delimiter, a DocBook `*-docinfo.xml`,
   admonition misuse, formatting violations, `<informalfigure>`, ordered lists
   used for procedures.
3. **Suggestions**: optional improvements that are not rule violations.
4. **For suse-documentation-style**: any language, wording, tone, or
   terminology observation, listed separately and not fixed here.

If the source is AsciiDoc rather than DocBook, or is a Best Practices paper, stop
and route it to `suse-best-practices-guide` instead.

For each finding, give:

- **File and location:** path and element or line.
- **Rule:** the layout, structure, syntax, or formatting rule that is violated.
- **Fix:** a concrete corrected snippet or the exact change required.

Close with a short statement of whether the book is structurally ready to build,
and list any language items to route to the `suse-documentation-style` skill.

## Scope

This skill covers **directory layout, file and directory naming, file
structure, and DocBook/XML syntax** for SUSE product documentation in DocBook,
including books, guides, release notes, and Smart Docs assemblies. It does not
judge language. For language, grammar, tone, and terminology, use the
`suse-documentation-style` skill. For AsciiDoc Best Practices articles, use the
`suse-best-practices-guide` skill. To validate or build a book, including in the
DAPS toolchain container, use the `suse-daps` skill. For the authoritative
source, consult [documentation.suse.com/style](https://documentation.suse.com/style)
(DocBook edition, chapters 4, 7, 9, and 10).

## Reference

- `references/docbook-conventions.md` contains the full rule set for layout,
  structure, markup, and formatting.
- `references/naming-conventions.md` contains the file and directory naming
  rules for classic DAPS and Smart Docs repositories, with the identifier chain.
- `references/element-examples.md` contains copy-ready DocBook markup for every
  element.
- Validation and builds, on the host or in the container: the `suse-daps` skill.
- SUSE Documentation Style Guide (DocBook):
  [documentation.suse.com/style](https://documentation.suse.com/style).
- Smart Docs naming and directory templates:
  [SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md).
- DocBook 5.2 element reference:
  [tdg.docbook.org](https://tdg.docbook.org/tdg/5.2/).
