# DocBook Conventions for SUSE Product Documentation (Rules Reference)

This file expands the rules in `SKILL.md`. It covers directory layout, file
structure, DocBook markup, and XML formatting only. For language and tone, use
the `suse-documentation-style` skill. Authoritative source: the
[DocBook edition of the SUSE Documentation Style Guide](https://documentation.suse.com/style),
chapters 4 (outline), 7 (structure and markup), 9 (managing documents), and 10
(formatting XML). Element details: [DocBook 5.2 reference](https://tdg.docbook.org/tdg/5.2/).

Copy-ready markup for every element below is in
[`element-examples.md`](element-examples.md). This file states the rules; that
file shows the markup.

SUSE product documentation uses the **GeekoDoc** Relax NG schema, which is
compatible with DocBook 5.2.

## Directory and file layout

```text
<repo>/
├── DC-<bookname>              # document config, one per book or variant
├── xml/
│   ├── MAIN.<set>.xml         # set or book root referenced by MAIN=
│   ├── book_<name>.xml        # book roots
│   ├── <prefix>_<topic>.xml   # chapters, articles, appendixes
│   ├── common_<name>.xml      # shared fragments
│   ├── generic-entities.ent
│   ├── product-entities.ent
│   └── schemas.xml
├── images/
│   └── src/
│       └── png/               # source images grouped by format
├── l10n/                      # generated translations
└── build/                     # generated output, not committed
```

- One DC file per book (or per documented variant), at the repository root.
- All DocBook sources under `xml/`, ending in `.xml`.
- Source images under `images/src/<format>/`.
- Metadata is inline `<info>`; DocBook repositories do not use
  `*-docinfo.xml`.
- Do not hand-edit `l10n/`; do not commit `build/`.

File and directory names, including the DC, MAIN, source, image, and identifier
rules, are in [`naming-conventions.md`](naming-conventions.md).

### Smart Docs (topic-oriented, new documentation)

```text
articles/<NAME>.asm.xml        # assembly
concepts/<NAME>.xml            # "what is" topics
references/<NAME>.xml          # option, table, and config references
tasks/<NAME>.xml               # "how to" topics (verb in gerund)
glues/<NAME>.xml               # intro, more information, what's next
common/<NAME>.xml              # shared entities, license, conventions
```

- DC name: `DC-<product token>-<slug>`, with an architecture in the slug only
  when the topic is architecture-specific.
- Product tokens: `SLES`, `SAP`, `HA`, `NVIDIA`, `Micro` (per doc-modular).
- Architectures: `x86-64`, `ppc`, `s390`, `arm`; omit when the article is
  architecture-independent.
- Name topics as `<topic>[-<subtopic>-<snippet-topic>-<title>]`; the external ID
  mirrors the file name and omits the topic type; internal resource IDs are the
  external ID prefixed with `_`.
- Images live flat under `images/`, not in format directories.

Naming rules are in [`naming-conventions.md`](naming-conventions.md).

## Document config (DC) file

- `MAIN=` must name an existing root document. In classic DAPS this is a
  `.xml` file, usually a `<set>`; in Smart Docs it is a bare assembly name
  resolved against `SRC_DIR="articles"`.
- `ROOTID=` must match the `xml:id` of the book or article to build inside
  MAIN, not necessarily MAIN's root element; DAPS uses it to select the subset
  to build from a set.
- Create a separate DC file for each profiled variant.
- Add `STRUCTID` when one Smart Docs assembly defines more than one structure.
- A DocBook guide must not point at `.adoc` sources.

Build and validate with `daps -d DC-<bookname> validate` and then
`daps -d DC-<bookname> html`. A failed validation or build is the first finding
to report.

Snippet: [document config file](element-examples.md#document-config-dc-file).

## Book outline

1. Preface
2. Chapters (grouped into parts if there are many)
3. *(optional)* Glossary
4. *(optional)* Appendixes

Each chapter contains: abstract (40–80 words), introduction, sections,
*troubleshooting* (`<qandaset>`), and *more information*.

- Do not put the product name or version in the title.
- Mark up `<productname/>` and `<productnumber/>`; optionally `<releaseinfo/>`.
- Add the standard `<legalnotice>`; update only the starting year.
- Add a Contributors appendix, or credit contributors on the title page for a
  small document with five or fewer external contributors.

Snippets: [minimal book skeleton](element-examples.md#minimal-book-skeleton),
[complete minimal book](element-examples.md#complete-minimal-book).

### Articles

A DocBook article, such as a release note or a Smart Docs assembly, uses
`<article>` instead of `<book>` and top-level `<section>` elements instead of
`<chapter>`.

- Keep the abstract, sections, troubleshooting, and *More information* parts.
- Add a preface or appendixes only when the project requires them.

Snippet: [minimal article skeleton](element-examples.md#minimal-article-skeleton).

### Structural elements

- `<part>` groups chapters; give it a `<title>` and an unprefixed `xml:id`.
- `<preface>` opens the book, before the first part or chapter.
- `<appendix>` follows the last chapter, after the glossary if one exists.
- `<abstract>` holds the 40–80 word summary and sits in `<info>`.
- Every one of these takes a `<title>` and, when referenced, an `xml:id`.

Snippet: [structural elements](element-examples.md#structural-elements).

## Sections

- `<chapter>` for chapters; `<sect1>`–`<sect3>` for sections.
- Never use `<sect4>` or `<sect5>`; flatten instead.
- Provide at least one introductory paragraph in every section; no lone
  subsections.

Snippet: [chapter and sections](element-examples.md#chapter-and-sections).

## Admonitions

- Types: `<note>`, `<tip>`, `<important>`, `<warning>`.
- Give every admonition a `<title>`.
- A warning precedes the action it protects against.
- Consequences must be concrete.
- Notes and tips carry information only, never an instruction.

Snippet: [admonitions](element-examples.md#admonitions).

## Application and product names

- Wrap product and application names in `<phrase role="productname">` to disable
  hyphenation of CamelCase names.
- Use the preferred product name over an acronym except where space is limited.

Snippet: [product and application names](element-examples.md#product-and-application-names).

## Command-line input and output

- Use `<screen>` for multi-line input, output, and code.
- Inline elements: `<command>` (a program or command), `<option>` (an argument),
  `<replaceable>` (text the user replaces), `<filename>`, `<varname>`,
  `<literal>`, and `<prompt>`.
- Prefer long-form options (`--non-interactive`, not `-n`).
- Use `sudo` instead of a root prompt where possible.
- Capitalize placeholders and use underscores, not spaces.
- Keep `<screen>` lines to 80 characters; do not add blank lines at the edges.
- Do not indent a multi-line `<screen>`.

Snippet: [command-line input and output](element-examples.md#command-line-input-and-output).

## Callouts

- `<co xml:id="co-…"/>` marks a point; `<callout arearefs="…">` explains it.
- No more than ten callouts per example.

Snippet: [callouts](element-examples.md#callouts).

## Cross-references and identifiers

- Use `<xref linkend="id"/>` to reference a titled element with an `xml:id`.
- IDs use `[a-z0-9-]` only, composed as `prefix-chapter-element`.
- Do not put a cross-reference in a title; do not label it "chapter" or
  "figure".

| Element | Prefix |
| --- | --- |
| appendix, book, chapter, part, preface, section, glossary | *none* |
| callout `<co>` | `co` |
| example | `ex` |
| figure | `fig` |
| glossterm | `gl` |
| itemizedlist (only if titled) | `il` |
| listitem | `li` |
| indexterm | `idx` |
| orderedlist | `ol` |
| procedure | `pro` |
| qandaset / qandadiv / qandaentry | `qa` |
| step | `st` |
| table | `tab` |
| variablelist | `vl` |
| varlistentry | `vle` |

Snippet: [cross-references](element-examples.md#cross-references).

## Indexes

- Use `<primary>` and, when needed, `<secondary>` inside `<indexterm>`.
- Give an `<indexterm>` an `xml:id` with the `idx` prefix only when something
  references it.
- Index terms a reader would look up, not every noun. Do not index the same term
  twice in one paragraph.
- Never put an `<indexterm>` inside a `<title>`, a `<screen>`, or an admonition
  title.

Snippet: [index entries](element-examples.md#index-entries).

## Emphasis

- Prefer wording for stress; use emphasis sparingly.
- Use `<emphasis>` for italics and `<emphasis role="bold">` only for genuine
  emphasis.

Snippet: [emphasis](element-examples.md#emphasis).

## Links

- Self-closing, with the `https://` prefix.
- Never use `<filename>` for a URL.
- Avoid third-party shorteners.
- Use `documentation.suse.com/...` with `html`, not `single-html`.
- Collect links in *More information*.

Snippet: [links](element-examples.md#links).

## Figures

- Avoid `<informalfigure>`; it skips alt text.
- Always provide `<textobject role="description">`, a `width`, and lowercase
  alphanumeric file names. For alt-text wording, use the
  `suse-documentation-style` skill.
- Reference images from `images/src/<format>/` in classic DAPS and from the flat
  `images/` directory in Smart Docs.

Snippet: [figures](element-examples.md#figures).

## Tables

- A table always has a title and should have an `xml:id`.
- Prefer more rows than columns; keep cells short; never leave a cell empty. For
  the wording of placeholder values, use the `suse-documentation-style` skill.

Snippet: [tables](element-examples.md#tables).

## Lists

- `<itemizedlist>` for unordered items, `<orderedlist>` only for strict order,
  `<variablelist>` for term/description pairs.
- Do not use `<orderedlist>` for sequential steps; use `<procedure>`.
- Introduce every list; at least two items; parallel items; max three levels.
- Add an `xml:id` only when the list has a `<title>`.

Snippet: [lists](element-examples.md#lists).

## Procedures

- Add `performance="optional"` to optional steps.
- One instruction per step, imperative mood.
- Use `<substeps>` for sub-steps.

Snippet: [procedures](element-examples.md#procedures).

## Question and answer (troubleshooting)

- Add `<qandadiv>` when there are more than ten questions.
- End every question with `?`.
- If an answer exceeds three paragraphs, link out.

Snippet: [question and answer](element-examples.md#question-and-answer).

## Keys and user interface items

- `function` values include `alt`, `control`, `shift`, `enter`, `escape`,
  `delete`, and others; use the self-closing form.
- `<guimenu>` for a single item; `<menuchoice>` for nested menus.

Snippet: [keys and user interface items](element-examples.md#keys-and-user-interface-items).

## Glossaries

- `<glossdiv>` groups terms; `<glosssee>`/`<glossseealso>` link entries;
  `<glosslist>` sorts alphabetically.
- Define verbs in the infinitive and nouns in the singular; for definition
  wording, use the `suse-documentation-style` skill.

Snippet: [glossaries](element-examples.md#glossaries).

## Profiling

- Attributes: `os`, `arch`, `condition`; separate multiple values with `;`.
- Drive the selection from the DC file (`PROFOS`, and so on).
- Leave shared content untagged.

Snippet: [profiling](element-examples.md#profiling).

## Remarks, comments, entities, and includes

- `<remark>` roles: `structure`, `language`, `needinfo`, `trans`.
- Use entities for product names and prompts; capitalize a leading entity with
  `<phrase role="style:sentencecase">`, but never inside `<command>` or
  `<systemitem>`.
- `<xi:include>` for chapters and shared fragments; a fragment included more
  than once must not contain `xml:id`.
- Use XML comments for internal notes; a comment must never contain `--` (use
  `-/-`).

Snippet: [remarks, comments, entities, and includes](element-examples.md#remarks-comments-entities-and-includes).

## XML formatting

- UTF-8, LF line endings.
- Maximum 100 characters per line, except unbreakable output, input, or URIs.
- Two spaces per indentation level; no tabs; no trailing whitespace.
- Block elements on their own lines; inline elements inline.
- Do not indent multi-line `<screen>`.
- Comments at document indentation, on their own line where feasible.

## Review note

Report layout, structure, syntax, and formatting findings here. Route every
language, wording, tone, and terminology observation to the
`suse-documentation-style` skill. If the source is AsciiDoc, use the
`suse-best-practices-guide` skill. For markup to copy, use
[`element-examples.md`](element-examples.md).
