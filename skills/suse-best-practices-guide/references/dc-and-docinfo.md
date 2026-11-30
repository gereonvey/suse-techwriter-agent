# DC File and docinfo.xml for SUSE Best Practices Guides (Reference)

This file describes the two build-control files of a SUSE Best Practices Guide:

- the **document config (DC) file**, which tells DAPS what to build, and
- the **`docinfo.xml` file**, which supplies the title page, document metadata,
  revision history, and abstract.

It covers structure, content, and the links between the two files. Directory
layout and AsciiDoc markup are in [`asciidoc-conventions.md`](asciidoc-conventions.md);
copy-ready snippets are in
[`asciidoc-element-examples.md`](asciidoc-element-examples.md); file, directory,
and identifier names are in
[`naming-conventions.md`](naming-conventions.md). Language, wording,
and metadata phrasing are reviewed with the `suse-documentation-style` skill.
Building and validating with DAPS is covered by the `suse-daps` skill.

The patterns below follow the
[SUSE Documentation Style Guide (AsciiDoc)](https://documentation.suse.com/style),
the DAPS `config` reference, and the templates and published guides in
[github.com/SUSE/suse-best-practices](https://github.com/SUSE/suse-best-practices).

## How the files fit together

```text
suse-best-practices/
├── DC-SBP-<name>              # DAPS document config, one per guide or variant
├── adoc/
│   ├── <name>.adoc            # root document named by MAIN= in the DC file
│   ├── <name>-docinfo.xml     # title page, metadata, revision history, abstract
│   └── <name>/                # optional: section files, only if the guide is split
└── images/
    └── src/
        └── svg/
            └── suse.svg       # logo referenced by docinfo.xml
```

The three names must agree:

| Link | Rule |
| --- | --- |
| DC file name | `DC-SBP-<name>` for Best Practices, `DC-<product>-<name>` for other series. Never shared between guides. |
| `MAIN=` value | The root AsciiDoc file name inside `adoc/`, **without** the `adoc/` path prefix. Must exist. |
| docinfo file name | The root document file name with the extension replaced by `-docinfo.xml`: `KMP-Manual-SLES16.adoc` → `KMP-Manual-SLES16-docinfo.xml`. Both files sit in `adoc/`. |
| docinfo activation | The root document declares `:docinfo:` in its attribute block. Without it the file is ignored. |
| Article ID | The root document carries an `[#art-...]` anchor before the title. The `xml:id` of `<revhistory>` in the docinfo is `rh-` plus that anchor. |

There is one DC file and one docinfo file per guide. For a profiled guide,
create one DC file per variant but keep a single docinfo file. File and
directory naming rules, including the variant pattern, are in
[naming conventions](naming-conventions.md).

## The DC file

### Copy-ready template

Copy the repository template and replace `<name>` and the optional comments:

```text
MAIN="<name>.adoc"

ADOC_TYPE="article"

ADOC_POST="yes"

# ADOC_ATTRIBUTES="--attribute os=sles"

# stylesheets
STYLEROOT=/usr/share/xml/docbook/stylesheet/sbp
FALLBACK_STYLEROOT=/usr/share/xml/docbook/stylesheet/suse2022-ns

XSLTPARAM="--stringparam publishing.series=sbp"

# DRAFT=yes
ROLE="sbp"
#PROFROLE="sbp"

DOCBOOK5_RNG_URI="http://docbook.org/xml/5.2/rng/docbookxi.rnc"
```

The DC file is a shell-style variable file, not XML and not AsciiDoc. Comments
start with `#`. Quote a value that contains spaces.

### Settings

| Setting | Required | Typical value | Purpose |
| --- | --- | --- | --- |
| `MAIN` | yes | `"<name>.adoc"` | Root document inside `adoc/`. |
| `ADOC_TYPE` | yes | `"article"` | Document type of the generated DocBook. Valid: `article`, `book`, `manpage`. Overrides `:doctype:` in the source. |
| `ADOC_POST` | yes | `"yes"` | Runs the DAPS postprocessing stylesheet on the DocBook that Asciidoctor produces. The SBP output depends on it. |
| `ROLE` | yes | `"sbp"` | Branding profile role for the Best Practices series. |
| `STYLEROOT` | yes | `/usr/share/xml/docbook/stylesheet/sbp` | SBP stylesheets. |
| `FALLBACK_STYLEROOT` | yes | `/usr/share/xml/docbook/stylesheet/suse2022-ns` | Stylesheets used when `STYLEROOT` is unavailable. |
| `XSLTPARAM` | yes | `"--stringparam publishing.series=sbp"` | Sets the published series label. |
| `DOCBOOK5_RNG_URI` | yes | `http://docbook.org/xml/5.2/rng/docbookxi.rnc` | Schema for validating the intermediate DocBook. |
| `ADOC_ATTRIBUTES` | optional | `"--attribute os=sles"` | Attribute overrides, one DC file per variant. |
| `DRAFT` | optional | `yes`, commented out | Draft watermark. Never ship a release with it enabled. |
| `ROOTID` | optional | `"art-sbp-<name>"` | Output root ID. When set, it must equal the `[#art-...]` anchor in the root document. |
| `PROFROLE` | optional | `"sbp"`, commented out | Profiling role. Leave commented unless the guide is profiled. |

### Rules and checks

- **Error:** `MAIN` is missing, points at a `.xml` file in an AsciiDoc guide, or
  names a file that does not exist under `adoc/`.
- **Error:** `ADOC_POST` is missing or not `"yes"`.
- **Error:** `ADOC_TYPE` is `book` or `manpage` for a Best Practices guide. A
  guide is an article.
- **Warning:** `ADOC_TYPE` is missing. DAPS then falls back to its `article`
  default, so the output is right but the DC file does not state the type.
- **Error:** `ROOTID` is set and does not match the `[#art-...]` anchor. DAPS
  then fails with `ROOTID "<id>" does not exist.`
- **Warning:** the `:doctype:` attribute is also set in the root document.
  `ADOC_TYPE` overrides it, so the two can silently disagree. Keep the type in
  the DC file only.
- **Warning:** a stale `ADOC_ATTRIBUTES` value selects a variant the content no
  longer matches, or an attribute the source never uses.
- **Warning:** `DRAFT=yes` is enabled, or commented-out legacy settings such as
  `FALLBACK_STYLEROOT=/usr/share/xml/docbook/stylesheet/suse2013-sbp-ns` are
  left in place.
- The DC file comment header names the guide it builds. A copy-pasted header
  that names another guide is a warning.

## The docinfo.xml file

### What kind of file it is

`<name>-docinfo.xml` is a **DocBook info fragment**, not a complete XML document.
It has several top-level elements and no single root element, because DAPS
merges it into the article info it generates. Two consequences:

- Do not wrap the content in a single root element.
- Do not treat `xmllint --noout` on the file as a check. It reports
  `Extra content at the end of the document`, which is expected here. Validate
  the guide with DAPS instead.

Observed conventions: UTF-8, LF line endings, two-space indentation, and
`<!-- ... -->` comments that explain each block. The repository template
`adoc/template-sbp-docinfo.xml` keeps every block, with comments, and is the
starting point for a new guide.

### Element order

The blocks appear in this order:

1. `<dm:docmanager>` with the bug tracker
2. `<meta name="series">`
3. `<meta name="category">`
4. `<meta name="task">`
5. `<meta name="title">`
6. `<meta name="description">`
7. `<meta name="social-descr">`
8. `<meta name="productname">`
9. `<meta name="platform">` (repeatable)
10. `<authorgroup>`
11. `<cover role="logos">`
12. `<revhistory>`
13. `<abstract>`

### Copy-ready docinfo template

Replace every placeholder. The comments may stay or be removed, but keep the
block order.

```xml
<dm:docmanager xmlns:dm="urn:x-suse:ns:docmanager">
  <dm:bugtracker>
    <dm:url>https://github.com/SUSE/suse-best-practices/issues/new</dm:url>
    <dm:product>GUIDE NAME FOR BUG REPORTS</dm:product>
  </dm:bugtracker>
</dm:docmanager>

<!--The title comes from the document title and meta name="title"-->
<!--<title>DOCUMENT TITLE</title>-->

<!--Series: Best Practices or Technical References-->
<meta name="series">Best Practices</meta>

<!--Exactly one category from the controlled list-->
<meta name="category">
  <phrase>SAP</phrase>
</meta>

<!--One to three tasks from the controlled list-->
<meta name="task">
  <phrase>High Availability</phrase>
  <phrase>Clustering</phrase>
  <phrase>Installation</phrase>
</meta>

<!--SEO and portal title, 29 to 55 characters-->
<meta name="title">SHORT DOCUMENT TITLE</meta>

<!--Description for the portal index page, 120 to 155 characters-->
<meta name="description">ONE-SENTENCE DESCRIPTION OF WHAT THE GUIDE COVERS</meta>

<!--Social sharing description, 55 characters maximum-->
<meta name="social-descr">ULTRA-SHORT DESCRIPTION</meta>

<!--Every SUSE product and version the guide is valid for-->
<meta name="productname">
  <productname version="16.0">SUSE Linux Enterprise Server</productname>
</meta>

<!--Every product shown on the cover and at the start of the HTML, including
    third-party products-->
<meta name="platform">SUSE Linux Enterprise Server 16.0</meta>
<meta name="platform">SAP HANA</meta>

<!--Contributors, credited on the title page-->
<authorgroup>
  <author>
    <personname>
      <firstname>FIRST NAME</firstname>
      <surname>SURNAME</surname>
    </personname>
    <affiliation>
      <jobtitle>JOB TITLE</jobtitle>
      <orgname>SUSE</orgname>
    </affiliation>
  </author>
</authorgroup>

<!--SUSE logo and, if required, partner logos in the same structure-->
<cover role="logos">
  <mediaobject>
    <imageobject role="fo">
      <imagedata fileref="suse.svg" width="5em" align="center" valign="bottom"/>
    </imageobject>
    <imageobject role="html">
      <imagedata fileref="suse.svg" width="152px" align="center" valign="bottom"/>
    </imageobject>
    <textobject><phrase>SUSE logo</phrase></textobject>
  </mediaobject>
</cover>

<!--Newest revision first. The ID is rh- plus the article ID anchor-->
<revhistory xml:id="rh-art-sbp-NAME">
  <revision>
    <date>YYYY-MM-DD</date>
    <revdescription>
      <para>WHAT CHANGED IN THIS REVISION</para>
    </revdescription>
  </revision>
</revhistory>

<!--Abstract: answer nugget plus the mandatory Best Practices disclaimer-->
<abstract>
  <para>
    40 TO 80 WORDS THAT STATE WHAT THE GUIDE COVERS AND WHY THE READER
    BENEFITS
  </para>

  <para>
    <emphasis role="strong">Disclaimer</emphasis>:
    Documents published as part of the SUSE Best Practices series have been
    contributed voluntarily by SUSE employees and third parties. They are meant
    to serve as examples of how particular actions can be performed. They have
    been compiled with utmost attention to detail. However, this does not
    guarantee complete accuracy. SUSE cannot verify that actions described in
    these documents do what is claimed or whether actions described have
    unintended consequences. SUSE LLC, its affiliates, the authors, and the
    translators may not be held liable for possible errors or the consequences
    thereof.
  </para>
</abstract>
```

### Title page and metadata blocks

**`dm:docmanager` and `dm:bugtracker`**

- Root element of the first block, with the namespace
  `urn:x-suse:ns:docmanager`. Keep the namespace declaration in the template.
- `dm:url` is the issue tracker URL of the repository, normally
  `https://github.com/SUSE/suse-best-practices/issues/new`.
- `dm:product` names the guide in the bug tracker. Use the full guide name, and
  update it when the title changes.

**`<meta name="series">`**

- Required, plain text, no `<phrase>`.
- `Best Practices` for this skill. `Technical References` is the other SUSE
  series; a guide that carries it belongs to a different series.

**`<meta name="category">`**

- Exactly one `<phrase>`. Two categories are an error.
- Controlled list: Third Party, Cloud, Containerization, Development Tools,
  High Availability, Tuning &amp; Performance, SAP, Security, Storage, Systems
  Management, Virtualization.
- A value outside the list is an error. The documentation team has the final
  say.

**`<meta name="task">`**

- One to three `<phrase>` elements; more than three is an error.
- Controlled list: Administration, Artificial Intelligence, Auditing,
  Authentication, Automation, Backup &amp; Recovery, Certification, Cloud,
  Clustering, Compliance, Configuration, Containerization, Container
  Management, Data Intelligence, Deployment, Design, Encryption, High
  Availability, Image Building, Implementation, Installation, Integration,
  Maintenance, Migration, Monitoring, Packaging, Security, Storage,
  Subscription Management, Troubleshooting, Upgrade &amp; Update,
  Virtualization, Vulnerability, Web.

**`<meta name="title">`**

- 29 to 55 characters. Plain text, no markup, no period.
- This is the SEO and portal title. It resolves attributes, so
  `= SAP {eic} on SUSE` becomes `SAP Edge Integration Cell on SUSE`.
- It may be a shortened form of the document title, but it must mean the same
  thing and must not introduce a product version the document title omits.

**`<meta name="description">`**

- 120 to 155 characters, one sentence or noun phrase, no markup and no closing
  period.
- Aimed at the portal index page and at search engines.

**`<meta name="social-descr">`**

- 55 characters maximum; acronyms are allowed here.
- Used for social sharing.

**`<meta name="productname">`**

- One `<productname version="…">` per SUSE product, with the official product
  name as text and the version in the attribute.
- Set `version` on every `productname`. Older guides sometimes omit it, which is
  a warning.
- List every SUSE product and version the guide is valid for.

**`<meta name="platform">`**

- Repeatable, plain text, one entry per product with its version, including
  third-party products such as SAP solutions.
- Shown on the cover and at the start of the HTML output.
- Keep it consistent with `productname`: a product that appears in one list and
  not the other is a warning.
- `Tuning &amp; Performance`, `Backup &amp; Recovery`, and `Upgrade &amp; Update`
  must be escaped in XML text as shown.

**`<authorgroup>`**

- One `<author>` per contributor, with `<personname>` (first name, surname) and
  `<affiliation>` (`jobtitle`, `orgname`).
- Guides with five or fewer contributors, all from outside the documentation
  team, credit them here on the title page. Do not also add a Contributors
  appendix.
- `<editor>` and `<othercredit>` are optional and often commented out. Remove
  or fill them; do not leave empty elements in a published guide.

### Logo block

- `<cover role="logos">` holds one `<mediaobject>` per logo.
- The SUSE logo is `suse.svg` from `images/src/svg/`, with `role="fo"` at
  `width="5em"` and `role="html"` at `width="152px"`, both aligned `center` and
  `valign="bottom"`.
- Add partner logos in the same structure, after the SUSE logo, and give each
  one a `<textobject>` with an alt-text phrase.
- Keep `fileref` to the bare file name. DAPS resolves it through the image
  directories, so `fileref="images/src/svg/suse.svg"` is wrong and
  `fileref="suse.svg"` is correct.

### Revision history

- `<revhistory>` takes an `xml:id` composed as `rh-` plus the article ID anchor
  from the root document: `[#art-sbp-kmp-manual-sles16]` pairs with
  `<revhistory xml:id="rh-art-sbp-kmp-manual-sles16">`. A missing `rh-` prefix
  or a mismatched ID is an error.
- Keep at least one `<revision>`; list the newest first.
- `<date>` uses `YYYY-MM-DD`. `<revdescription>` holds one or more `<para>`.
- Update the date in place on significant changes: a new or removed feature, a
  non-cosmetic image change, a fixed broken link, or a metadata change. Do not
  update it for typos, grammar fixes, editorial reviews, or formatting.
- Do not add a second revision history in the AsciiDoc source, and do not also
  set `:revdate:` in the root document.

### Abstract

- `<abstract>` holds two `<para>` elements.
- The first paragraph is the abstract itself: 40 to 80 words, a factual answer
  nugget, no procedure and no marketing. It may reference attributes such as
  `{sles}`; keep them identical to the attribute block of the root document.
- The second paragraph is the standard Best Practices disclaimer, starting with
  `<emphasis role="strong">Disclaimer</emphasis>:`. Missing or paraphrased
  disclaimer text is an error.
- The abstract lives here, not in the AsciiDoc body. Do not repeat it after the
  document title, and do not include images or examples.

### Optional metadata

These keys appear in some guides. Use them only when the series or the
publishing process requires them; otherwise leave them out or commented out.

| Key | Content | Notes |
| --- | --- | --- |
| `type` | `<phrase>` or text, for example `Getting Started` | Used by Technical References, not by Best Practices. |
| `techpartner` | One or more `<phrase>` elements | Third-party partners in the guide. |
| `published` | `YYYY-MM-DD` | Publication date, usually commented out because the build sets it. |

## Review checklist

Report findings as errors, warnings, or suggestions, with the file path, the
block or line, the rule, and a corrected snippet.

Errors:

- DC file missing, or `MAIN` missing, wrong, or pointing at a non-existent file.
- `ADOC_POST` not `"yes"`, or `ADOC_TYPE` set to `book` or `manpage`.
- `ROOTID` set but not matching the `[#art-...]` anchor.
- A failed `daps validate` or build.
- `:docinfo:` missing although a docinfo file exists, or a docinfo file that is
  not named after the root document.
- `[#art-...]` anchor missing, or `<revhistory xml:id>` not `rh-` plus that
  anchor.
- Category outside the list, or more than one category phrase.
- More than three task phrases.
- Missing disclaimer paragraph in `<abstract>`, or a missing `<abstract>`.
- Unescaped `&` or `<` in docinfo text, or a wrapper element around the whole
  fragment.
- Empty `dm:product`, or `html`/`fo` logo images missing from `<cover>`.

Warnings:

- `:doctype:` set in the source as well as `ADOC_TYPE` in the DC file.
- Title outside 29 to 55 characters, description outside 120 to 155, or
  `social-descr` longer than 55.
- `productname` without a `version` attribute, or a `platform` list that does
  not match the `productname` list.
- Stale `dm:product`, stale `ADOC_ATTRIBUTES`, or a DC comment header naming a
  different guide.
- `DRAFT=yes` left enabled, or legacy fallback stylesheets still present.
- Revision date not bumped for a significant change, or bumped for a typo.
- A docinfo `<title>` that is active and differs from the document title.
- Empty `<editor>` or `<othercredit>` elements.

Suggestions:

- Remove template comments and leftover placeholders once the metadata is
  filled in.
- Add `<meta name="type">`, `<meta name="techpartner">`, or
  `<meta name="published">` only when the publishing process needs them.

## Reference

- SUSE Documentation Style Guide (AsciiDoc): outline, revision information,
  profiling, and managing documents.
  [documentation.suse.com/style](https://documentation.suse.com/style)
- Repository templates:
  [`template-DC-sbp-filename`](https://github.com/SUSE/suse-best-practices/blob/main/template-DC-sbp-filename),
  [`adoc/template-sbp.adoc`](https://github.com/SUSE/suse-best-practices/blob/main/adoc/template-sbp.adoc),
  and [`adoc/template-sbp-docinfo.xml`](https://github.com/SUSE/suse-best-practices/blob/main/adoc/template-sbp-docinfo.xml).
- DAPS configuration keys, including `ADOC_TYPE`, `ADOC_POST`, and
  `ADOC_ATTRIBUTES`:
  [openSUSE/daps `etc/config.in`](https://github.com/openSUSE/daps/blob/main/etc/config.in).
- Metadata limits for title, description, and social description:
  [SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md).
- File, directory, and identifier names:
  [`naming-conventions.md`](naming-conventions.md).
- Validation and builds: the `suse-daps` skill.
