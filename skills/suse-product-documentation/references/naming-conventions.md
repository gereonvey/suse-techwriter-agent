# File and Directory Naming Conventions (Reference)

This file extracts the naming conventions of SUSE product documentation from
the public source repositories. It covers file names, directory names, and the
identifier chain that follows from them.

Each rule states whether it is **hard** (the build, DAPS, or the schema depends
on it) or **common practice** (the majority style, which new documentation
should follow). Naming is a structure concern, so it is reviewed here, not with
`suse-documentation-style`.

SUSE product documentation uses two source layouts, both built with DAPS:

- **Classic DAPS:** a repository of books and articles, assembled from a
  `<set>` or `<book>` root. Examples: `SUSE/doc-sle`, `SUSE/doc-ses`.
- **Smart Docs:** a repository of assemblies and topics. Example:
  `SUSE/doc-modular`.

The rules differ where the layouts differ; where they do not, the rule is
stated once.

## Where the conventions come from

The `github.com/susedoc` repositories are **draft-build mirrors**, not
sources. Each mirror has a single `gh-pages` branch with generated HTML, and its
description names the source repository:

```text
susedoc/doc-sle          → SUSE/doc-sle
susedoc/doc-modular      → SUSE/doc-modular
susedoc/doc-slesforsap   → SUSE/doc-slesforsap
```

Use the `SUSE/` source repository for names, DC files, and markup; use the
`susedoc` mirror only to check what a build produces. This file is based on the
sources listed under [Reference](#reference).

## The two source layouts

Classic DAPS repository:

```text
<repo>/
├── DC-<bookname>                 # one per book or profiled variant
├── DEF-<build-set>               # build manifest, optional
├── doc-kit.conf                  # generated doc-kit manifest, do not edit
├── xml/
│   ├── MAIN.<set>.xml            # set or book root named by MAIN=
│   ├── book_<name>.xml           # book roots
│   ├── <prefix>_<topic>.xml      # chapters, articles, appendixes
│   ├── common_<name>.xml         # shared fragments
│   ├── generic-entities.ent      # entities
│   ├── product-entities.ent
│   └── schemas.xml               # schema locating rules
├── images/src/<format>/          # png/, jpg/, svg/, dia/, originals/
└── l10n/                         # generated translations; layout varies
```

Smart Docs repository:

```text
<repo>/
├── DC-<product-token>-<slug>     # one per article or structure
├── doc-kit.conf                  # generated doc-kit manifest, do not edit
├── articles/<name>.asm.xml       # assemblies
├── concepts/<name>.xml           # "what is" topics
├── tasks/<name>.xml              # "how to" topics
├── references/<name>.xml         # option, table, and config references
├── glues/<name>.xml              # intro, more information, what's next
├── snippets/<name>.xml           # shared text fragments
├── common/                       # entities, legal notice, license
├── images/                       # images, normally flat
├── topicmaps/                    # optional topic maps
└── l10n/<lang>/DC-<name>         # translated DC files and sources
```

## DC file names

Pattern: `DC-<product-token>-<topic>[-<variant>]`

| Property | Observed across 292 DC files |
| --- | --- |
| Prefix | `DC-` in every file |
| Extension | none |
| Separators | 290 hyphen-only, 2 mixed, none underscore-only |
| Case | 267 contain an uppercase letter after `DC-` |
| Length | 7 to 52 characters, median 22 |
| Product tokens | `SLES` 106, `SAP` 70, `NVIDIA` 44, `HA` 19, `SLE` 18, `SLED` 10, `opensuse` 8, `ses` 8, `caasp` 5 |
| Location | repository root in every repository |

- **Hard:** the file sits at the repository root and has **no extension**. DAPS
  is called as `daps -d DC-<bookname>`. Where a repository translates DC files,
  they keep the same name under `l10n/`.
- **Hard:** the name starts with `DC-`, contains no spaces, and uses ASCII
  letters, digits, and separators only.
- **Common practice:** use hyphens as the only separator.
  `DC-SLES-administration`, `DC-SLED-gnome-user`, `DC-ses-security`.
- **Common practice:** keep the leading product token in its official form
  (usually uppercase) and lowercase the rest of the topic. Embedded product
  names may stay capitalized: `DC-SLES-nvidia-vgpu`,
  `DC-SAP-NVIDIA-jetson`, not `DC-sles-NVIDIA-vGPU`.
- **Common practice:** name the DC after the book it builds. `DC-SLES-autoyast`
  points at `ROOTID=book-autoyast`; `DC-SLES-administration` points at
  `ROOTID=book-administration`.
- **Warning:** a separator mix, as in `DC-SAP-pf_bb_config` or
  `DC-SLES-pf_bb_config`. Only two of 292 DC names mix separators, and both come
  from the same topic name. These are legacy names; do not add new ones.

### Product tokens in practice

| Token | Meaning | Example |
| --- | --- | --- |
| `SLES` | SUSE Linux Enterprise Server | `DC-SLES-security` |
| `SLED` | SUSE Linux Enterprise Desktop | `DC-SLED-tuning` |
| `SLE-Micro` | SUSE Linux Enterprise Micro | `DC-SLE-Micro-podman` |
| `SAP` | SLES for SAP Applications | `DC-SAP-saptune` |
| `NVIDIA` | SLES for NVIDIA | `DC-NVIDIA-cockpit` |
| `HA` | SUSE Linux Enterprise High Availability | `DC-HA-introduction` |
| `ses`, `caasp`, `cap`, `hpc`, `vmdp` | product-specific repositories | `DC-ses-all`, `DC-cap-guides` |

Product tokens inside a DC name are uppercase for most products but lowercase
for `ses`, `caasp`, `cap`, and `vmdp`. Follow the repository you are editing.
The `opensuse` token is also lowercase: `DC-opensuse-autoyast`,
`DC-opensuse-security`.

### Variants

A profiled book has **one DC file per variant** and normally **one** root
document:

```text
DC-SLES-all                 → MAIN="MAIN.SLEDS.xml"  (no ROOTID: builds the set)
DC-SLES-html                → MAIN="MAIN.SLEDS.xml"  (HTML variant of the set)
DC-SLES-administration      → MAIN="MAIN.SLEDS.xml"  ROOTID=book-administration
DC-SLED-administration      → MAIN="MAIN.SLEDS.xml"  ROOTID=book-administration
```

- **Hard:** each DC file sets its own profiling (`PROFOS`, `PROFARCH`,
  `PROFCONDITION`) and must produce output under its own name; two DC files must
  not write the same output file.
- **Common practice:** keep one root document per product set, not one per book.
  `SUSE/doc-sle` has 46 DC files but only three set roots: `MAIN.SLEDS.xml`,
  `MAIN.SLE-Micro.xml`, and `MAIN.opensuse.xml`.
- **Common practice:** for a single book, the DC name and the book name match:
  `DC-hpc-guide` → `MAIN.hpc-guide.xml` + `ROOTID=book-hpc`.

### Smart Docs DC files

```text
DC-<product-token>-<slug>            DC-SLES-active-directory
MAIN="<slug>.asm.xml"                MAIN="active-directory.asm.xml"
SRC_DIR="articles"                   IMG_SRC_DIR="images"
```

- **Hard:** `MAIN=` names the assembly relative to `SRC_DIR="articles"`, so the
  value is a bare file name such as `active-directory.asm.xml`, not a path.
- **Hard:** `STRUCTID=` is required when one assembly defines more than one
  structure; otherwise two DC files that share an assembly cannot be told apart.
- **Common practice:** the DC suffix matches the assembly base, with the product
  token in front: `DC-HA-introduction` → `ha-introduction.asm.xml`. The assembly
  base may repeat the product prefix even though the DC already carries it.
- **Common practice:** put an architecture in the slug only when the topic is
  architecture-specific: `DC-SLES-x86-64-agama-based-installation`,
  `DC-SAP-ppc-agama-based-installation`, `DC-SLES-arm-deployment-pxe-client`.
- **Common practice:** when several DC files share one assembly, name each DC
  after the structure it selects:
  `DC-HA-installing-three-node-cluster` and
  `DC-HA-installing-two-node-cluster` both use
  `ha-installing-cluster.asm.xml` with different `STRUCTID` values.
- **Warning:** a leading underscore, as in the legacy `_DC-SLES-rootless-podman`.
  The underscore marks a disabled template or scratch file; do not use it for a
  live DC.

## MAIN document names

Pattern: `MAIN.<set-or-book>.xml`, `MAIN-<set-or-book>.xml`, or
`MAIN_<set-or-book>.xml`

| Repository | Delimiter | Example |
| --- | --- | --- |
| `doc-sle`, `doc-ses`, `doc-hpc`, `doc-public-cloud`, `doc-slert`, `doc-vmdp` | `.` | `MAIN.SLEDS.xml`, `MAIN.susestorage.xml` |
| `doc-slesforsap` | `-` | `MAIN-SLES4SAP-guide.xml` |
| `doc-cap` | `_` | `MAIN_cap_guides.xml` |

- **Hard:** the value of `MAIN=` must name an existing file relative to the
  source directory. A missing target breaks the build.
- **Hard:** the name ends in `.xml` and contains no spaces.
- **Common practice:** use `MAIN.<name>.xml` for new work. It is dominant: six
  of the eight classic repositories use it, and `doc-sle` alone has 470 files in
  `xml/` behind three such roots.
- **Common practice:** the part after the delimiter names the product set, not
  the book, when the root is a `<set>`: `MAIN.SLEDS.xml` covers SLED and SLES
  books; `MAIN.SLE-Micro.xml` covers the Micro books.
- **Warning:** `MAIN-<name>.xml` and `MAIN_<name>.xml` are legacy styles. Do not
  introduce a new delimiter; keep the one the repository already uses.

### Set roots and `ROOTID`

A classic MAIN file may be a `<set>` or a `<book>`:

```text
<!-- MAIN.SLEDS.xml -->
<set version="5.2" xml:id="set-sleds"> … </set>

<!-- DC-SLES-administration -->
MAIN="MAIN.SLEDS.xml"
ROOTID=book-administration
```

- **Hard:** `ROOTID` must match the `xml:id` of the book or article to build
  **inside** the MAIN document, not necessarily the root element of MAIN. In
  `doc-sle`, `MAIN.SLEDS.xml` has `xml:id="set-sleds"`, while
  `DC-SLES-administration` selects `book-administration`.
- **Hard:** omit `ROOTID` only when the whole MAIN document is the deliverable,
  as in `DC-SLES-all`. An empty `ROOTID=""` is also accepted, but do not point
  `ROOTID` at an ID that does not exist.
- **Common practice:** quote the `ROOTID` value: `ROOTID="book-administration"`.
  Unquoted values work, but quoted values match `MAIN=` and are easier to scan.

## Section and topic file names

### Classic DAPS sources

All DocBook sources live flat under `xml/`. Across the eight classic
repositories there are 746 XML files:

| Property | Count |
| --- | --- |
| All lowercase | 736 |
| Contains an underscore | 659 |
| Contains a hyphen | 48 |
| Mixes hyphen and underscore | 17 |
| Starts with a digit | 1 (`64bit_issues.xml`) |

Names start with a **function prefix** that states what the file is:

| Prefix | Use | Examples |
| --- | --- | --- |
| `book_` | Book root | `book_administration.xml`, `book_storage_admin.xml` |
| `art_`, `art-`, `article_` | Article root; repositories differ | `art_raspberry-pi.xml`, `art-kubevirt.xml`, `article_openscap.xml` |
| `cha_` | Chapter fragment | `cha_introduction.xml` (`doc-public-cloud`) |
| `app_` | Appendix | `app_trouble_tips.xml`, `app_upstream_projects.xml` |
| `preface_` | Preface | `preface_admin.xml`, `preface_security.xml` |
| `common_` | Shared fragment included by several books | `common_legal.xml`, `common_intro_feedback.xml` |

Some repositories add a product or topic prefix instead of a function prefix:

| Prefix | Repository | Examples |
| --- | --- | --- |
| `s4s_` | `doc-slesforsap` | `s4s_planning.xml`, `s4s_installation_sap.xml` |
| `adm_` | `doc-sle` | `adm_shell.xml`, `adm_sudo.xml` |
| `admin_` | `doc-ses` | `admin_ceph_cephfs.xml`, `admin_rbd.xml` |
| `deployment_` | `doc-sle` | `deployment_boot_parameters.xml`, `deployment_expert_partitioner.xml` |
| `deploy_` | `doc-ses` | `deploy_salt.xml`, `deploy_bootstrap.xml` |
| `security_` | `doc-sle` | `security_acls.xml`, `security_aide.xml` |
| `tuning_` | `doc-sle` | `tuning_cgroups.xml`, `tuning_intro.xml` |
| `bp_` | `doc-ses` | `bp_troubleshooting_cephfs.xml` |
| `dashboard_` | `doc-ses` | `dashboard_about.xml`, `dashboard_cluster.xml` |
| `vmdp_` | `doc-vmdp` | `vmdp_install.xml`, `vmdp_best_practices.xml` |

- **Hard:** the file ends in `.xml`, stays directly in `xml/`, and its name
  matches its reference in the MAIN or book document.
- **Common practice:** lowercase with underscores:
  `book_administration.xml`, `security_acls.xml`. Underscores dominate in
  classic sources (659 of 746 files).
- **Common practice:** name structural roots and shared fragments with a
  function prefix, and content fragments with their topic or product prefix.
- **Common practice:** keep the name stable. The file name is a link target in
  MAIN and in translations; renaming it is a build-wide change.
- **Warning:** one leading digit, `64bit_issues.xml`. An XML name that starts
  with a digit is legal, but it reads as a version number; prefer
  `bitness-issues.xml` or a topic prefix.

### Smart Docs assemblies and topics

| Directory | Count in `doc-modular` | File pattern | Example |
| --- | --- | --- | --- |
| `articles/` | 99 | `<name>.asm.xml` | `active-directory.asm.xml` |
| `concepts/` | 201 | `<name>.xml` | `active-directory-about.xml` |
| `tasks/` | 357 | `<name>.xml` | `active-directory-joining-domain.xml` |
| `references/` | 134 | `<name>.xml` | `agama-cli-reference.xml` |
| `glues/` | 61 | `<name>.xml` | `agama-installation-more-info.xml` |
| `snippets/` | 45 | `<name>.xml` | `tls-certificates-issuing-common-steps.xml` |
| `common/` | 6 | `<name>.xml` or `.ent` | `legal.xml`, `generic-entities.ent` |

- **Hard:** an assembly ends in `.asm.xml`. The `.asm` marker is what tells DAPS
  and reviewers that the file is an assembly, not a topic.
- **Hard:** topic files stay in the directory that matches their type; a task
  does not live in `concepts/`.
- **Common practice:** lowercase, hyphenated:
  `active-directory-joining-domain.xml`, not
  `active_directory_joining_domain.xml`. All but two of the 356 image names in
  `doc-modular` follow the same style.
- **Common practice:** name a task with a gerund that describes the activity:
  `active-directory-joining-domain.xml`, `cockpit-creating-users.xml`,
  `cockpit-managing-bonds.xml`. Noun phrases also occur
  (`active-directory-login.xml`); the gerund is the preferred pattern.
- **Common practice:** name a concept with its subject, optionally with
  `about-` or `-introduction`: `active-directory-about.xml`,
  `about-firewalld.xml`, `agama-introduction.xml`.
- **Common practice:** name a glue after the navigation it provides:
  `-more-info`, `-more-information`, `-whats-next`.
- **Warning:** a file name and its `xml:id` that use different word forms:
  `active-directory-joining-domain.xml` carries
  `xml:id="active-directory-join-domain"`. The file name may use the gerund
  while the ID uses the verb, but mismatches make `xref` targets harder to find.
  Pick one form and use it in both places.

## Metadata and build files

| File | Purpose | Naming rule |
| --- | --- | --- |
| `DEF-<build-set>` | OBS/doc-kit build manifest at the repository root | **Common practice:** `DEF-` plus the product or build set |
| `doc-kit.conf` | Generated doc-kit manifest: document type and file hashes | **Hard:** never hand-edit |
| `<root base>-docinfo.xml` | Title page and metadata for an AsciiDoc book | **Hard (AsciiDoc only):** root base plus `-docinfo.xml` |
| `schemas.xml` | Schema locating rules for the directory | **Common practice:** one per topic directory |

DEF file names in the repositories:

```text
DEF-SLES-manuals         # doc-sle
DEF-SLED-manuals         # doc-sle
DEF-SLE-Micro-manuals    # doc-sle
DEF-opensuse-manuals     # doc-sle
DEF-ses-manual           # doc-ses
DEF-SLE-RT-virtualization # doc-slert
```

A DEF file maps an output format to a DC suffix and a copyright file:

```text
html    SLES-html          common_copyright_gfdl.xml ok https://api.suse.de SUSE:SLE-15-SP3:GA
pdfsub  SLES-administration common_copyright_gfdl.xml
```

- **Hard:** each line names a DC file that exists, by its suffix after `DC-`.
  A DEF line for a missing DC breaks the OBS build.
- **Common practice:** one DEF file per build set, with `html` first when the
  set also builds HTML.

### docinfo files

- **Hard (DocBook repositories):** do not add a `*-docinfo.xml`. Metadata lives
  in an inline `<info>` element in the `<set>`, `<book>`, `<article>`, or
  `<assembly>`. All eight classic DocBook repositories have zero docinfo files.
- **Hard (`doc-caasp` exception):** the AsciiDoc repository names docinfo files
  after the root document: `adoc/book_admin-docinfo.xml`,
  `adoc/book_architecture-docinfo.xml`, plus a shared `adoc/docinfo.xml`.
- **Warning:** adding a `*-docinfo.xml` to a DocBook repository that uses
  inline `<info>`. It is not read, and the metadata then lives in two places.

## Entity and schema file names

Entity files are named after their scope:

| File | Contents |
| --- | --- |
| `generic-entities.ent` | Product names, prompts, and cross-product phrases |
| `product-entities.ent` | Product-specific names and versions |
| `network-entities.ent` | Host names, IP addresses, and network examples |
| `entity-decl.ent` | Legacy combined entity declarations |
| `network-decl.ent` | Legacy network declarations |
| `phrases-decl.ent` | Reusable phrases |
| `repeated-content-decl.ent` | Repeated content fragments |

Schema locating files: `schemas.xml` (most repositories), `db5-schemas.xml` and
`susedoc-schemas.xml` (`doc-slert`), and `schema.xml` (`doc-cap`).

- **Hard:** the entity file name is referenced from a `DOCTYPE` declaration, so
  renaming it without updating every source breaks validation.
- **Common practice:** use `generic-entities.ent`, `product-entities.ent`, and
  `network-entities.ent` for new work; keep the `-decl.ent` names only in
  repositories that already use them.

## Image file names

| Property | Classic repositories | `doc-modular` |
| --- | --- | --- |
| Location | `images/src/<format>/` | `images/` (flat); 61 under `images/src/<format>/`, 2 under `images/temp/` |
| Format directories | `png/`, `jpg/`, `svg/`, `dia/`, `originals/`, `odg_masters/` | `images/src/<format>/` for 61 legacy files |
| Total images | 768 | 356 |
| All lowercase | all | 354 |
| Hyphen | hyphen or underscore, mixed | 200 |
| Underscore | underscore dominant | 150 |
| Spaces or leading digits | none | none |

- **Hard:** ASCII letters, digits, hyphens, and underscores only. No spaces and
  no non-ASCII characters; a space breaks the image reference in the build.
- **Hard:** the file name and extension in `<imagedata fileref="…"/>` must
  match the file on disk exactly, including case.
- **Common practice (classic):** lowercase, topic first, in a format directory:

  ```text
  images/src/png/aa-notify.png
  images/src/svg/slemicro_upgrade_paths.svg
  images/src/jpg/rpi_image_macos_sles12sp3.jpg
  ```

- **Common practice (Smart Docs):** lowercase, hyphenated, flat under
  `images/`:

  ```text
  images/agama-installation-sap-authentication.png
  images/predictable-naming-schema-boot.png
  ```

- **Common practice:** name the image after what it shows, not after the step
  number: `agama-installation-sap-storage.png`, not `step-12.png`.
- **Warning:** a format directory that does not match the extension, and a
  working file (`drawio/`, `dia/`, `odg_masters/`, `originals/`) stored next to
  the published image. Keep sources separate and point `<imagedata>` at the
  exported format.
- **Warning:** the two capitalized Smart Docs names, `images/SCCLogin.png` and
  `images/Select_datastore_that_contains_imported_vmdk.png`. They are legacy;
  do not add new ones.

## Translation directory names

The `l10n/` layout differs by repository, so confirm it before adding a file:

| Repository | Layout | Example |
| --- | --- | --- |
| `doc-sle` | `l10n/<product>/<lang>/` | `l10n/sles/de-de/xml/…`, `l10n/sled/ja-jp/images/src/png/…` |
| `doc-slesforsap` | `l10n/<lang>/<guide>/` | `l10n/ja-jp/guide/xml/MAIN-SLES4SAP-guide.xml` |
| `doc-modular` | `l10n/<lang>/DC-<name>` | `l10n/de-de/DC-HA-introduction` |
| `doc-hpc`, `doc-public-cloud`, `doc-slert`, `doc-cap`, `doc-vmdp`, `doc-ses`, `doc-caasp` | no `l10n/` directory | — |

- **Hard:** `<lang>` is a lowercase language tag such as `de-de` or `ja-jp`.
- **Hard:** a translated DC file keeps the English DC file name exactly.
- **Hard:** do not hand-edit `l10n/` content; translations are generated and
  synchronized by the translation toolchain.
- **Warning:** inventing a new `l10n/` depth. `doc-sle` uses
  `l10n/<product>/<lang>/`, while `doc-slesforsap` uses
  `l10n/<lang>/<guide>/`; a third layout in the same repository may not be
  picked up.

## Identifier chain

Every identifier derives from the file and document names.

Classic DAPS:

```text
DC-SLES-administration
  → MAIN="MAIN.SLEDS.xml"          # set root, xml:id="set-sleds"
  → ROOTID=book-administration     # book inside the set
  → <book xml:id="book-administration">
  → <chapter xml:id="security"> …
  → <revhistory xml:id="rh-book-administration">
```

Smart Docs:

```text
DC-NVIDIA-active-directory
  → MAIN="active-directory.asm.xml"
  → <assembly>
  → <structure xml:id="active-directory">          # selected by MAIN or STRUCTID
  → <resource xml:id="_active-directory-about"
              href="../concepts/active-directory-about.xml"/>
  → <topic xml:id="active-directory-about">
  → <revhistory xml:id="rh-active-directory">
```

- **Hard:** content identifiers use lowercase letters, digits, and hyphens only;
  never underscores, dots, or spaces. The only underscore is the leading `_` on
  a Smart Docs resource `xml:id`, which distinguishes the reference from its
  target.
- **Hard:** a `STRUCTID` value must match a `<structure xml:id>` in the assembly.
- **Hard:** a resource `xml:id` starts with an underscore and mirrors the topic
  ID. The underscore distinguishes the reference from the target.
- **Common practice:** derive the structure ID from the assembly base:
  `active-directory.asm.xml` → `active-directory`, and
  `NVIDIA-Jetson.asm.xml` → `nvidia-jetson`. None of the 107 structures in
  `doc-modular` carries an `article-` prefix; the template placeholder
  `article-example` is not the live convention.
- **Common practice:** derive the revision history ID as `rh-` plus the
  structure slug: `rh-active-directory`. 80 of 107 structures match exactly;
  where they differ, treat the pair as a defect unless the structure selects a
  variant, as in `agama-based-installation` →
  `rh-sle-agama-installation-x86-64`.
- **Error:** a `ROOTID` that does not match any `xml:id` in MAIN. Either DAPS
  cannot resolve the target, or the DC and the document disagree.
- **Warning:** a topic `xml:id` that differs from the file base, as in
  `active-directory-joining-domain.xml` with
  `xml:id="active-directory-join-domain"`. Rename one to match the other, or
  record why they differ.

## Recommended naming for new documentation

Classic DAPS book:

```text
DC-<PRODUCT>-<topic>[-<variant>]        DC-SLES-security
xml/MAIN.<set>.xml                      MAIN.SLEDS.xml
xml/book_<topic>.xml                    book_security.xml
xml/<prefix>_<topic>.xml                security_acls.xml
xml/common_<topic>.xml                  common_legal.xml
images/src/<format>/<topic>-<subject>.png
<book xml:id="book-<topic>">
```

Smart Docs article:

```text
DC-<PRODUCT>-<topic>[-<arch>]           DC-SLES-active-directory
articles/<topic>.asm.xml                articles/active-directory.asm.xml
concepts/<topic>-about.xml              concepts/active-directory-about.xml
tasks/<topic>-<gerund>.xml              tasks/active-directory-joining-domain.xml
glues/<topic>-more-info.xml             glues/active-directory-more-info.xml
images/<topic>-<subject>.png            images/agama-installation-sap-storage.png
<structure xml:id="<topic>">
<revhistory xml:id="rh-<topic>">
```

Rules of thumb:

1. Hyphens only in a DC, assembly, or topic name; no spaces, underscores, or
   mixed case. Classic `xml/` sources use underscores, so keep the repository's
   separator instead of mixing both.
2. One DC file per book, structure, or variant; the DC name and the target
   book or assembly should be recognizable from each other.
3. Keep `MAIN=` a bare file name in Smart Docs (`SRC_DIR` supplies the
   directory) and a source-relative file name in classic DAPS.
4. Let `ROOTID` select the book inside a set, and omit it only when the whole
   set is the deliverable.
5. Name a Smart Docs assembly `<topic>.asm.xml` and match its DC suffix.
6. Put an architecture in the name only when the topic is architecture-specific.
7. Reuse one lowercase slug across the DC, the assembly, the structure ID, and
   the revision history ID.
8. Keep images in the layout the repository already uses: format directories in
   classic DAPS, flat `images/` in Smart Docs.

## Review checklist

Errors:

- A DC file with an extension, or not at the repository root.
- `MAIN=` pointing at a missing file, or at an `.adoc` file in a DocBook
  repository.
- `ROOTID` that does not match any `xml:id` in MAIN, or a `STRUCTID` that does
  not match a structure.
- A `.xml` source outside `xml/` in a classic repository, or a topic outside its
  type directory in Smart Docs.
- An assembly that does not end in `.asm.xml`.
- A file name containing a space or a non-ASCII character.
- An identifier containing an underscore, a dot, or an uppercase letter, except
  the leading `_` of a Smart Docs resource ID.
- Two DC files that build the same output.
- A DEF line that names a missing DC file.

Warnings:

- A DC or XML name that mixes hyphens and underscores.
- A `MAIN-` or `MAIN_` delimiter in a repository that otherwise uses `MAIN.`.
- A `*-docinfo.xml` in a DocBook repository that uses inline `<info>`.
- A legacy leading underscore on a DC file (`_DC-…`).
- An uppercase image name, or a new Smart Docs image name with underscores.
- An image stored outside the repository's image layout.
- A topic file name and `xml:id` that use different word forms.
- A translated DC file that does not match the English DC name.

Suggestions:

- Align an older book's names when its files are edited anyway.
- Prefer function prefixes (`book_`, `art_`, `app_`) in classic sources when a
  file has no clear topic prefix.
- Prefer a single architecture-independent assembly over parallel
  architecture-specific DC files when the content is identical.

## Reference

- Source repositories analyzed:
  [SUSE/doc-sle](https://github.com/SUSE/doc-sle),
  [SUSE/doc-slesforsap](https://github.com/SUSE/doc-slesforsap),
  [SUSE/doc-hpc](https://github.com/SUSE/doc-hpc),
  [SUSE/doc-ses](https://github.com/SUSE/doc-ses),
  [SUSE/doc-public-cloud](https://github.com/SUSE/doc-public-cloud),
  [SUSE/doc-slert](https://github.com/SUSE/doc-slert),
  [SUSE/doc-cap](https://github.com/SUSE/doc-cap),
  [SUSE/doc-vmdp](https://github.com/SUSE/doc-vmdp),
  [SUSE/doc-caasp](https://github.com/SUSE/doc-caasp), and
  [SUSE/doc-modular](https://github.com/SUSE/doc-modular).
- Draft builds: [github.com/susedoc](https://github.com/susedoc). These mirrors
  contain generated HTML only.
- Naming and directory conventions for Smart Docs:
  [SUSE/doc-modular templates](https://github.com/SUSE/doc-modular/blob/main/templates/README.md).
- DC file and document structure rules:
  [`docbook-conventions.md`](docbook-conventions.md).
- Layout and markup rules for Best Practices articles:
  the `suse-best-practices-guide` skill and its
  [`naming-conventions.md`](../../suse-best-practices-guide/references/naming-conventions.md).
- Validation and builds: the `suse-daps` skill.
