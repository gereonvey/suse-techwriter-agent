---
name: suse-daps
description: Validates and builds SUSE documentation with DAPS, either from a host installation or from the SUSE DAPS toolchain container. Use when a document must be validated or built, when daps is not installed on the host, when reproducing the SUSE documentation CI checks, or when a DAPS validation or build fails. Covers DocBook and AsciiDoc documents, container image references, build output paths, and error diagnosis. Does not review content; defers language to suse-documentation-style and markup to suse-product-documentation or suse-best-practices-guide.
---

# DAPS: Validate and Build SUSE Documentation

This skill runs the DocBook Authoring and Publishing Suite (DAPS) and reports
what it produced. It is an execution skill: it does not judge layout, markup, or
language. Run the matching review skill for content findings.

| Task | Skill |
| --- | --- |
| Validate or build a document | **suse-daps** (this skill) |
| DocBook layout, structure, and markup | `suse-product-documentation` |
| AsciiDoc layout, structure, and markup | `suse-best-practices-guide` |
| Language, grammar, tone, terminology | `suse-documentation-style` |

## Step 1: choose the runtime

Prefer a host installation; fall back to the container. The container is the
reference environment for CI parity, so use it when the results must match the
SUSE documentation CI. Run each check as a single, unchained command (do not
use `which`, `; echo`, or `|| echo`):

```sh
command -v daps    # host installation present?
```

```sh
docker version     # container runtime available?
```

- **Host `daps` present:** run `daps` directly (or use `scripts/daps-container.sh`,
  which runs host `daps` automatically when present).
- **No host `daps`, container runtime present:** run `<skill-base-dir>/scripts/daps-container.sh`
  or `<skill-base-dir>/scripts/build-guide.sh` (see [Scripts](#scripts)).
- **Neither present:** stop and report that validation and build are not
  possible. Do not infer a result from reading the sources.

If the host installation and the container disagree, report both results and
note the version of each. The toolchain is fixed at openSUSE Leap 15.6 and DAPS
4.0 beta 18; a project that depends on older DAPS behavior can differ. Build such
a branch with the image that matches it.

## Scripts

The skill ships two helper scripts in `scripts/`. Resolve their paths against
this skill's base directory and run them from the documentation repository root;
they use the current working directory as the document repository. Prefer these
wrapper scripts over assembling raw `docker run` commands:

- `<skill-base-dir>/scripts/daps-container.sh <DC-file> <validate|html|pdf> [daps options...]`
  runs DAPS on the host when `daps` is on the `PATH`. Otherwise it runs the SUSE
  toolchain container, mounts the current directory at `/work`, and passes the
  DC file and any extra DAPS options through.
- `<skill-base-dir>/scripts/build-guide.sh <DC-file> [html|pdf|all]` runs
  `validate` first, then the requested build target.

They do not replace the checks in Steps 3 to 5.

## Step 2: locate the document config

DAPS addresses a document by its DC (document configuration) file, not by its
source file. Commands are run from the repository root.

Locate the `DC-*` file at the repository root using the built-in `glob` tool
with pattern `DC-*` (or `read` on the repository directory), not shell `ls` or
`find`.

- Read the DC file with the `read` tool before running anything. It defines
  `MAIN` and `ROOTID`, and those values determine the build output paths.
- One DC file per document or documented variant. If several exist, ask which
  one to build, or validate each and report per DC file.
- For an AsciiDoc document, check that the DC file sets `ADOC_POST="yes"` and
  that `ROOTID` exists as an anchor in the root `.adoc` file.

## Step 3: validate

Prefer the skill's wrapper script from the repository root (it uses host `daps`
when available and falls back to the container automatically):

```sh
"<skill-base-dir>/scripts/daps-container.sh" DC-<name> validate
```

Or directly when `daps` is installed on the host:

```sh
daps -d DC-<name> validate
```

- Success prints `Document is valid.` and exits with code 0.
- Failure prints a schema error or the missing reference and exits non-zero. The
  exit code makes the command usable in a pipeline.
- Report the failing rule and the file or ID it names, not the whole log.

To reproduce the CI extended validation checks:

```sh
"<skill-base-dir>/scripts/daps-container.sh" DC-<name> validate \
  --extended-validation=ids,images,inlines
```

The extended checks cover the `xml:id` character set, missing and duplicated
images, and empty inline elements. If stylesheet resolution fails during
host validation, pass
`--styleroot /usr/share/xml/docbook/stylesheet/nwalsh5/current/` directly to
`daps`.

## Step 4: build

Prefer the skill's wrapper script from the repository root, which always runs
`validate` before building the target:

```sh
"<skill-base-dir>/scripts/build-guide.sh" DC-<name> html
```

Or with host `daps` directly:

```sh
daps -d DC-<name> validate && daps -d DC-<name> html
```

Results are written to `build/`. The directory name is the DC file name without
the `DC-` prefix; the output directory is the `ROOTID`.

| Command | Output |
| --- | --- |
| `daps -d DC-<name> html` | `build/<name>/html/<ROOTID>/` |
| `daps -d DC-<name> html --single` | `build/<name>/single-html/<ROOTID>/index.html` |
| `daps -d DC-<name> pdf` | `build/<name>/<ROOTID>_en.pdf` |

PDF output is rendered with `fop`. An `/etc/daps/xep` directory exists in the
container, but XEP itself is not installed, so the `--xep` option does not work.

## Step 5: report

State, in this order:

1. The runtime used: host DAPS with its version, or the container image
   reference (and digest when one was pinned).
2. The DC file and the subcommands that ran.
3. The result: exit code and the decisive line of output. Quote the first error,
   not the whole log.
4. The output paths for a build, or the fact that no output was produced.
5. Any check that was skipped, and why. Never imply a document was validated
   when it was not.

## Running DAPS in the container

The SUSE documentation team publishes the complete toolchain, so no host
installation is needed. The image has no entrypoint, so every `docker run` needs
a command.

```sh
docker run --rm -v "$PWD":/work -w /work \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
  daps -d DC-<name> validate
```

The container sees only the mounted directory tree, so run it from the
repository root. The default user is root, which leaves root-owned output on
Linux; pass `-u "$(id -u):$(id -g)"` to avoid that.

A shell function makes the container behave like a host installation:

```sh
daps() {
  docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work \
    registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
    daps "$@"
}
```

Use a different function name if the host already provides `daps`, and change
the body to match.

For the full reference, including image contents, the mini image for
validation-only pipelines, digest pinning, interactive shells, and file
ownership, load `references/container.md`.

## Diagnosing a failed run

| Symptom | Cause and action |
| --- | --- |
| `ROOTID "<id>" does not exist.` | The AsciiDoc root file lacks the `[[<id>]]` anchor. Add it before the title, and set `ADOC_POST="yes"` in the DC file. |
| Schema validation error | The source breaks the GeekoDoc schema. Report the element, attribute, and file that the message names. GeekoDoc v2 is the container default. |
| Missing or duplicated image, bad `xml:id`, empty inline element | These are extended-validation findings. Rerun with `--extended-validation=ids,images,inlines` to see the full list. |
| Stylesheet resolution failure during validation | Rerun with the CI `--styleroot` pin shown in Step 3. |
| `permission denied` on `build/` after a container run | Root-owned output. Rerun with `-u "$(id -u):$(id -g)"`, or remove only `build/` with `sudo rm -rf build`. |
| Container exits immediately with no action | The image has no entrypoint. Pass a command such as `daps …` or `sh -c '…'`. |
| `git fetch` or `git push` fails in the container | `git` is installed without credentials. Run Git operations on the host. |
| `--xep` has no effect | XEP is not part of the image. Use `fop`, the default PDF renderer. |

## Guardrails

- Run DAPS from the repository root, so relative paths in `MAIN`, includes, and
  images resolve.
- Do not edit generated output: `build/`, `l10n/`, or anything the DC file
  generates. Investigate `build/` instead of changing it by hand.
- Do not delete anything outside `build/`. Scope any removal to the build
  directory of the document you are working on.
- Do not pin a digest for normal development; use `latest`. Pin a digest only
  when results must be reproducible or must match a specific CI run.
- Report DAPS output verbatim. Do not summarize a validation error into a claim
  about what the document contains.

## Reference

- `scripts/daps-container.sh` and `scripts/build-guide.sh`: host and container
  wrappers for validation and builds, described in [Scripts](#scripts).
- `references/container.md`: the DAPS toolchain container in full, including
  image contents, all build targets, CI reproduction, interactive use, file
  ownership, digest pinning, and limitations.
- Container project and package sources:
  [Documentation:Containers](https://build.opensuse.org/project/show/Documentation:Containers).
- CI workflows and actions that use these images:
  [openSUSE/doc-ci](https://github.com/openSUSE/doc-ci).
- SUSE Documentation Style Guide: [documentation.suse.com/style](https://documentation.suse.com/style).
