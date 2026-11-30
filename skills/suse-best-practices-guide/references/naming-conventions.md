# File and Directory Naming Conventions (Reference)

This file extracts the naming conventions of a SUSE Best Practices Guide.
It covers file names, directory names, and the identifier chain that follows
from them.

Each rule below states whether it is **hard** (the build or the toolchain depends on it) or
**common practice** (the majority style, which new guides should follow). The
guide itself is AsciiDoc unless stated otherwise.

The SUSE Documentation Style Guide fixes the layout (`adoc/`,
`images/src/<format>/`) and delegates file and image naming to the SUSE
doc-modular templates. Those templates prescribe a topic-first
`<TOPIC>[-<SUBTOPIC>-<SNIPPET-TOPIC>-<TITLE>]` scheme and use lowercase names
in their examples. This file applies that scheme to the Best Practices
repository and records where the repository still deviates.

DC file and docinfo content rules are in [`dc-and-docinfo.md`](dc-and-docinfo.md);
layout and markup rules are in
[`asciidoc-conventions.md`](asciidoc-conventions.md). Naming is a structure
concern, so it is reviewed here, not with `suse-documentation-style`.

## The naming chain

Every name in a guide derives from one guide name:

```text
DC-SBP-<name>                              # DC file, no extension
adoc/<Name>.adoc                           # root document, named by MAIN=
adoc/<Name>-docinfo.xml                    # title page and metadata
adoc/<Name>/<Name>-<section>.adoc          # section files, only if split
[#art-<slug>]                              # article ID in the root document
<revhistory xml:id="rh-art-<slug>">        # revision history in docinfo.xml
```

`<slug>` is a shortened, lowercase, hyphenated form of `<Name>`. It is not
required to be identical to the file name, but it must be unique and must match
between the anchor and the `revhistory`.

## Repository layout

```text
<repo>/
├── DC-SBP-<name>              # DC files, one per guide, at the repository root
├── adoc/                      # all AsciiDoc sources
├── images/src/<format>/       # png/, svg/, jpg/, vsd/
├── l10n/<lang>/               # ja-jp/, ko-kr/, common/
├── attic/                     # retired material
└── .github/workflows/         # CI validation and build
```

- **Hard:** the source DC files sit at the repository root and have **no file
  extension**. Translated DC files may mirror them under `l10n/<lang>/`.
- **Hard (style guide):** for AsciiDoc sources, `adoc/`; for images,
  `images/src/<format>/`. The repository still has 23 legacy SVGs directly in
  `images/src/` (see [Image file names](#image-file-names)).
- **Hard:** translations live under `l10n/<lang>/`, where `<lang>` is a
  lowercase language tag such as `ja-jp` or `ko-kr`. `l10n/common/` holds
  untranslated shared files.
- **Common practice:** retired material moves to `attic/`. The repository also
  contains `adoc/attic/` and `adoc/old/` from earlier cleanups; use one location
  and do not leave retired guides in `adoc/`.
- **Common practice:** one `suse-ai/` subtree exists with its own `adoc/` and
  `images/`. Treat it as a separate project with the same internal layout.

## DC file names

Pattern: `DC-<series>-<topic>[-<variant>]`

| Property | Observed |
| --- | --- |
| Series tokens | `SBP` (55), `SAP` (13), `SLES4SAP` (13), `TRD` (4), `OS_` (3), then `KMP`, `CaaSP3`, `RKE`, `RKE2`, `SAPDI`, `SAPDI3`, `SLES`, `SLES12SP3` |
| Separators | 89 of 97 hyphen-only, 8 mix in underscores, none underscore-only |
| Length | 10 to 64 characters, median 29 |
| Name vs root document | 22 of 54 AsciiDoc guides use `DC-` plus the exact root base |

- **Hard:** the name starts with `DC-` and contains no spaces or non-ASCII
  characters.
- **Common practice:** use `DC-SBP-` for a new Best Practices guide. `DC-TRD-`
  marks Technical References, and product tokens such as `DC-SAP-` or
  `DC-SLES4SAP-` mark product-specific series.
- **Common practice:** keep the name identical to the root document base:
  `DC-SBP-SLES4SAP-sap-infra-monitoring` →
  `SLES4SAP-sap-infra-monitoring.adoc`.
- **Common practice:** end the name with the product and version when the guide
  is version-specific: `DC-SBP-AMD-EPYC-5-SLES15SP6`,
  `DC-SLES4SAP-hana-angi-scaleup-perfopt-16`.
- **Warning:** a separator mix such as `DC-SAP_S4HA10_SetupGuide-SLE15` or
  `DC-SAP_HA740_SetupGuide_AWS`. These are legacy names; do not add new ones.
- **Warning:** a DC name that is hard to relate to its root document, as in
  `DC-RKE-SAP-DI31` → `SAPDI31-RKE-Instguide.adoc`. The build works, but the
  pairing becomes hard to audit.

### Variants

A profiled guide has one DC file per variant and **one** root document:

```text
DC-TRD-SLES-SAP-HA-automation-quickstart-cloud-aws
DC-TRD-SLES-SAP-HA-automation-quickstart-cloud-azure
DC-TRD-SLES-SAP-HA-automation-quickstart-cloud-gcp
   → MAIN="TRD-SLES-SAP-HA-automation-quickstart-cloud.adoc"
   → ADOC_ATTRIBUTES=" --attribute AWS=1"
   → OUTPUTNAME=TRD-SLES-SAP-HA-automation-quickstart-cloud-aws
```

- **Hard:** each variant writes its own output file. The three variant DC files
  in the repository achieve this by matching the DC name suffix to
  `OUTPUTNAME`.
- **Error:** two DC files that select the same variant and write the same output
  file. The repository contains one such pair,
  `DC-SAP_S4HA10_SetupGuide-SLE15` and `DC-SAP-S4HA10-setupguide-sle15`, which
  share the root `SAP-S4HA10-setupguide-sle15.adoc` and the default output name.

## Root document names

Pattern: `<Topic>-<Product or scenario>-<Version>.adoc`

- **Hard:** an AsciiDoc root has **no `MAIN-` prefix**. `MAIN-SBP-<name>.xml` is
  the legacy DocBook convention. `MAIN=` may point at any existing `.adoc` file.
- **Hard:** the name ends in `.adoc` and contains no spaces.
- **Common practice:** build the name from official product tokens, not
  marketing wording: `KMP-Manual-SLES16`, `SLES4SAP-HANAonKVM-15SP2`,
  `SLES4SAP-hana-sr-guide-PerfOpt-15`.
- **Common practice:** put the version last, in one of the established forms:
  `-SLES15SP6`, `-sle16`, `-15SP4`, `-16`, or `-and-later`.
- **Common practice:** hyphens as the only separator. Across the 54 AsciiDoc
  roots: 41 hyphenated, 10 underscore, 2 all lowercase, 1 mixed.
- **Common practice:** start with a capital letter. 52 of 54 roots do; the two
  lowercase exceptions are `sap-nw740-sle15-setupguide.adoc` and
  `sap_hana_azure-main_document.adoc`.
- **Warning:** underscores and capitals inside the same name, as in
  `OS_Security_Hardening_Guide_for_SAP_HANA_SLES15_SP2_and_later.adoc`. The name
  mixes separators and casing, which makes it hard to match against the DC name
  and the identifiers.
- **Warning:** an unexplained `-Main`, `-master`, or `-main_document` suffix. It
  marks the root of a multi-file guide, but the DC and docinfo already do that.

## docinfo names

- **Hard:** `<root base>-docinfo.xml`, in the same directory as the root
  document.

  ```text
  adoc/KMP-Manual-SLES16.adoc  →  adoc/KMP-Manual-SLES16-docinfo.xml
  ```

- **Hard:** the file is named `<root base>-docinfo.xml` and sits in the same
  directory as the root document. In the repository all 54 AsciiDoc roots do;
  a guide without one, or with a docinfo named after anything else, is an
  error.
- **Hard:** the root document declares `:docinfo:`. The file name alone does not
  activate it.

## Section and snippet names

Section files exist only in a split guide. A guide normally consists of its root
document alone; split it only on user request, when it is very long and complex,
when it already uses a multi-file layout, or when it includes sections from
other guides to reuse them and keep a single source of truth.

In a split guide, two layouts are in use. In both, the guide name is normally
repeated as a prefix:

```text
# grouped
adoc/<Name>/<Name>-<section>.adoc
adoc/SLES4SAP-hana-angi-scaleup-perfopt-16/SLES4SAP-hana-angi-scaleup-perfopt-16-planning.adoc

# flat
adoc/<Name>-<section>.adoc
adoc/SLES4SAP-sap-infra-monitoring-loki.adoc
```

- **Common practice:** prefix a section file with the guide name. A bare
  `introduction.adoc` next to several guides is ambiguous. Two active files do
  not carry the prefix: `SAPNotes_HANA20_angi_16.adoc` and a `Var_` parameter
  snippet. Keep such exceptions rare and recognizable.
- **Common practice:** group the files in `adoc/<Name>/` once a split guide has
  more than a handful of section files. The largest guide uses 27 files in one
  directory.
- **Common practice:** name the section part after its topic, in one or two
  lowercase words: `-about`, `-scope`, `-planning`, `-cluster`, `-administration`,
  `-references`, `-legal`, `-appendix`.
- **Common practice:** `.txt` for files that are included verbatim and are not
  AsciiDoc, such as example output:
  `<Name>-example-cib.txt`, `<Name>-administration-crmmon.txt`.
- **Common practice:** `Var_` plus the guide name for variable and parameter
  snippets: `Var_SLES4SAP-hana-angi-16.txt`,
  `Var_SLES4SAP-hana-angi-param-16.txt`.

### Shared includes

Shared, guide-independent material uses a different prefix:

| Prefix | Use | Examples |
| --- | --- | --- |
| `common_` | Untranslated shared fragments included by many guides | `common_sbp_legal_notice.adoc`, `common_gfdl1.2_i.adoc`, `common_intro_feedback.adoc`, `common_intro_typografie.adoc`, `common_copyright_gfdl.adoc` |
| `<Product>-` | Topic files reused within one product family | `SAP-EIC-General.adoc`, `SAP-EIC-ImagePullSecrets.adoc`, `SAP-K8s-HA.adoc` |

- **Hard:** never rename a shared `common_` file per guide; reference it
  unchanged.
- **Warning:** a guide-local section that is prefixed like a shared product file
  but used once. It hides the ownership.

## Image file names

Images belong in `images/src/<format>/<name>.<ext>`, with one directory per
format.

The repository holds 1,186 images under `images/`: 1,163 in format directories
and 23 legacy `.svg` files directly in `images/src/`. By extension across both
locations: 901 `.png`, 275 `.svg`, 8 `.jpg`, 1 `.odg`, and 1 `.vsdx`. Naming is
the least consistent part of the repository:

| Property | Count |
| --- | --- |
| All lowercase | 687 |
| Contains capitals | 476 |
| Contains a hyphen | 950 |
| Contains an underscore | 237 |
| Starts with a digit | 113 |

Three styles appear:

- **Legacy numbered screenshots:** `002-SCT-CaaSP.png`,
  `014-Harvester-Installation-13.png`, `032a-SCT-CaaSP.png`. The number is the
  step, the trailing letter marks an inserted step. Capitalized words are the
  rule here.
- **Current topic-based names:** `suma-powervm-yast-raid.png`,
  `suse-security-report-2024-stats.png`,
  `trd_sles-sap-ha-automation-quickstart-cloud-gcp-bucket.png`. Lowercase, with
  the topic first.
- **Diagram files:** `sles4sap_nw740_resources.svg`,
  `slsa_threat-sources.svg`, with underscores and capitals mixed in.

Rules for a new guide:

- **Hard:** ASCII letters, digits, hyphens, and underscores only. No spaces and
  no non-ASCII characters.
- **Hard (style guide):** one format directory per file type under
  `images/src/<format>/`. The 23 files directly in `images/src/` are legacy
  deviations, and so are the three files whose extension does not match their
  directory: `jpg/…-bucket.png`, `svg/…svg.odg`, and `vsd/…vsdx`.
- **Common practice:** lowercase, hyphens only, topic first:
  `<topic>-<subject>[-<number>].png`. This is the SUSE doc-modular naming
  scheme and the dominant current style.
- **Hard:** the logo used by `docinfo.xml` stays at `images/src/svg/suse.svg`
  and is referenced as the bare file name `suse.svg`.
- **Warning:** an existing non-conforming image name is not a build error. Flag
  it as a warning and rename only when the image is touched anyway, because the
  file name is referenced from the source.

## Identifier chain

```text
<Name>.adoc  →  [#art-<slug>]  →  <revhistory xml:id="rh-art-<slug>">
```

- **Hard:** lowercase letters, digits, and hyphens only.
- **Hard:** the `art-` prefix on the article anchor and the `rh-` prefix on the
  revision history.
- **Hard:** the same `<slug>` in both places. All but three guides in the
  repository comply; treat the three exceptions as defects, not precedents:
  - `SAPDI3-RKE2-Install.adoc` pairs `art-art-sapdi3-rke2-install` with
    `rh-art-sapdi3-rke2-install`.
  - `SLES4SAP-sap-infra-monitoring-SLES15SP7-and-later.adoc` pairs
    `art-sap-infra-monitoring-sles15sp7-and-later` with
    `rh-art-sap-infra-monitoring`.
  - `SLES4SAP-hana-angi-scaleup-perfopt-16.adoc` pairs
    `art-sles4sap-hana-angi-perfopt-16` with
    `rh-art-sles4sap-hana-angi-perfopt-15`.
- **Common practice:** derive the slug from the file name and shorten it where
  needed:

  | Root file | Article ID |
  | --- | --- |
  | `OS_Security_Hardening_Guide_for_SAP_HANA_SLES12.adoc` | `art-os-sec-guide-saphana-sles12` |
  | `SLES4SAP-hana-angi-scaleup-perfopt-16.adoc` | `art-sles4sap-hana-angi-perfopt-16` |
  | `SAP-EIC-Main.adoc` | `art-sap-eic-slemicro` |

- **Error:** a doubled `art-art-` prefix on the article anchor. Both
  `SAPDI3-RKE2-Install.adoc` and `SAPDI3-SUSE-VMWare-VSAN.adoc` carry it; the
  correct form is `art-sapdi3-…`.
- **Warning:** a slug that carries no recognizable part of the file name.

## Recommended naming for a new guide

```text
DC-SBP-<Topic>-<Product>-<Version>          DC-SBP-SLES4SAP-hana-angi-perfopt-16
adoc/<Topic>-<Product>-<Version>.adoc       SLES4SAP-hana-angi-perfopt-16.adoc
adoc/<same base>-docinfo.xml
adoc/<same base>/<same base>-<section>.adoc
images/src/<format>/<topic>-<subject>[-<n>].<ext>   images/src/png/suma-powervm-yast-raid.png
[#art-<shortened lowercase slug>]
<revhistory xml:id="rh-art-<same slug>">
```

Rules of thumb:

1. Hyphens only; no spaces, underscores, or mixed case in new names.
2. No `MAIN-` prefix on AsciiDoc sources.
3. One DC file per guide or variant; the DC name and the root base should match.
4. Name the docinfo after the root document, never after the guide title.
5. Prefix every section and snippet with the root base, use `Var_<base>` for
   parameter snippets, or use `common_` for shared material.
6. Derive one lowercase slug and reuse it for `art-` and `rh-art-`.

## Review checklist

Errors:

- A DC file with an extension, or not at the repository root.
- `MAIN=` pointing at a `.xml` file in an AsciiDoc guide.
- An AsciiDoc root that is not under `adoc/`, or does not end in `.adoc`.
- A docinfo file that is not named `<root base>-docinfo.xml`, or sits in a
  different directory.
- A missing `:docinfo:` declaration, or a docinfo without a matching root.
- A file name containing spaces or non-ASCII characters; in a newly added file,
  also uppercase letters or underscores.
- An identifier other than `[a-z0-9-]`, a doubled `art-art-` prefix, or `art-`
  and `rh-art-` slugs that differ.
- Two DC files that write the same output file.

Warnings:

- A DC name that is hard to relate to its root base.
- Mixing hyphens and underscores in one name.
- A legacy numbered or capitalized image name.
- A root name with `-Main`, `-master`, or `-main_document`.
- An image stored directly in `images/src/` instead of a format directory.
- An image whose extension does not match its format directory.
- A renamed shared `common_` file, or a copy of one.
- A section file that does not carry the guide-name prefix, in a split guide.

Suggestions:

- Align an older guide's names when its files are edited anyway.
- When a guide is split, prefer grouping section files in `adoc/<Name>/` once it
  grows past a handful of sections.

## Reference

- Published guides and templates:
  [github.com/SUSE/suse-best-practices](https://github.com/SUSE/suse-best-practices),
  including [`template-DC-sbp-filename`](https://github.com/SUSE/suse-best-practices/blob/main/template-DC-sbp-filename),
  [`adoc/template-sbp.adoc`](https://github.com/SUSE/suse-best-practices/blob/main/adoc/template-sbp.adoc),
  and [`adoc/template-sbp-docinfo.xml`](https://github.com/SUSE/suse-best-practices/blob/main/adoc/template-sbp-docinfo.xml).
- Naming and directory conventions for articles, topics, DC files, and images:
  [SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md).
- The style guide delegates file and image names to those templates:
  [SUSE Documentation Style Guide (AsciiDoc), section 8.3.2](https://documentation.suse.com/style/current/single-html/style-guide-adoc/index.html#sec-file-markup).
- ID prefixes and composition:
  [`asciidoc-conventions.md`](asciidoc-conventions.md#cross-references-and-identifiers).
- DC file and docinfo structure: [`dc-and-docinfo.md`](dc-and-docinfo.md).
