# DAPS Toolchain Container (Reference)

This file expands the container section of `SKILL.md`. It describes how to pull
the image, validate a document, build output, and reproduce the SUSE
documentation CI checks. The commands were verified against the digest listed in
[Pinning the container version](#pinning-the-container-version).

For the review rules that apply after a successful build, use the format skill:
`suse-product-documentation` for DocBook, `suse-best-practices-guide` for
AsciiDoc. For language and tone, use `suse-documentation-style`. This reference
covers the toolchain only.

## What the image contains

| Property | Value |
| --- | --- |
| Reference | `registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain:latest` |
| Platforms | `linux/amd64` and `linux/arm64`, so Apple Silicon runs it natively |
| Base | openSUSE Leap 15.6 |
| DAPS | 4.0 beta 18 |
| User | root, uid 0 |
| Entrypoint | none. The default command is `/bin/bash` |
| Preset schema | `~/.config/daps/dapsrc` sets `DOCBOOK5_RNG_URI` to `urn:x-suse:rng:v2:geekodoc-flat`, so GeekoDoc v2 is the default |
| Tools | `daps`, `xmllint`, `xsltproc`, `fop`, `asciidoctor`, `python3`, `git` |

The image is self-contained. It has no entrypoint, so every `docker run` needs a
command. A run without one opens `/bin/bash`.

## Prerequisites

- Docker or a compatible container runtime is installed.
- The documentation repository is checked out locally.
- The repository contains a DC (document configuration) file.

## Validating a document

Pull the image once:

```sh
docker pull registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain
```

Change into the repository, mount it, and pass the DC file name relative to the
mount point:

```sh
cd ~/doc/my-guide
docker run --rm -v "$PWD":/work -w /work \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
  daps -d DC-my-guide validate
```

A valid document prints `Document is valid.` and exits with code 0. An invalid
document prints the schema error or the missing reference and exits with a
non-zero code, which makes the command usable in a pipeline.

### Defining a shell function

To avoid repeating the long image reference, define a function in your shell
profile:

```sh
daps() {
  docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work \
    registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
    daps "$@"
}
```

With this function defined, `daps -d DC-my-guide validate` behaves as if DAPS
were installed. The function mounts the directory that is current when it is
called, so run it from the repository root. The container sees nothing outside
that directory tree.

Use a different function name if the host already provides `daps`. The function
body then needs the same name change.

## Building output

Build targets are the usual DAPS subcommands. Run validation and the build in a
single container start to avoid startup cost:

```sh
docker run --rm -v "$PWD":/work -w /work \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
  sh -c 'daps -d DC-my-guide validate && daps -d DC-my-guide html'
```

Results are written to `build/` in the mounted repository. The directory name
comes from the DC file name with the `DC-` prefix removed, and the output
directory from `ROOTID`.

| Command | Output |
| --- | --- |
| `daps -d DC-my-guide html` | `build/my-guide/html/<ROOTID>/` |
| `daps -d DC-my-guide html --single` | `build/my-guide/single-html/<ROOTID>/index.html` |
| `daps -d DC-my-guide pdf` | `build/my-guide/<ROOTID>_en.pdf` |

PDF output is rendered with `fop`, which is installed. An `/etc/daps/xep`
directory exists, but XEP itself is not part of the image, so the `--xep`
option does not work.

## Validating AsciiDoc guides

For a SUSE Best Practices Guide or another AsciiDoc document, `ROOTID` must
exist as an anchor in the `.adoc` file. Without the anchor, validation fails
with a misleading message:

```text
ERROR: Fatal: ROOTID "art-sbp-test" does not exist.
```

Add the anchor before the document title and set `ADOC_POST` in the DC file:

```text
MAIN="MAIN.adoc"
ROOTID="art-sbp-test"
ADOC_POST="yes"
```

```text
[[art-sbp-test]]
= Container test

== Test section
```

With the anchor in place, `daps -d DC-SBP-test validate` reports
`Document is valid.` The same rule applies to a full build.

## Reproducing the CI checks

The SUSE documentation CI uses the same image family. Its `gha-build` action
runs the large image, and its `gha-validate` action runs the smaller
`opensuse-daps-toolchain-mini` image with extended checks.

To reproduce the validation checks locally:

```sh
docker run --rm -v "$PWD":/work -w /work \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain \
  daps --styleroot /usr/share/xml/docbook/stylesheet/nwalsh5/current/ \
       --builddir build/DC-my-guide \
       -d DC-my-guide validate --extended-validation=ids,images,inlines
```

The extended checks cover the `xml:id` character set, missing and duplicated
images, and empty inline elements. The `--styleroot` pin is the one the CI uses
to keep stylesheet resolution from failing during validation.

`opensuse-daps-toolchain-mini` is available under the same registry path on both
architectures. Use it for a validation-only pipeline, because it leaves out the
PDF toolchain and pulls much less data.

## Running an interactive shell

Start a shell in the container to explore a failing build:

```sh
docker run --rm -it -v "$PWD":/work -w /work \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain
```

The repository is available at `/work`, and `daps` keeps its intermediate files
in `build/` for inspection. Run `daps --commands` for the list of subcommands and
`daps html --help` for the options of a single subcommand.

## Handling file ownership

The container runs as root. On Linux the build output is then owned by root,
which blocks the next host-side run. Two approaches work:

- Pass `-u "$(id -u):$(id -g)"` as in the shell function above.
- Keep the default user and remove the output with `sudo rm -rf build`.

On macOS the mounted files appear as the host user either way, because of the
virtualization layer. Add `build/` to `.gitignore` if the project does not
already ignore it.

## Pinning the container version

The `latest` tag follows the 15.6 image rebuilds. Pin the digest for
reproducible builds:

```sh
docker pull registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain@sha256:956a6c69c7ff6fe2428efef46f88431ba57e064690c06bebc5fccd628b4dae7e
```

That digest is the current amd64 manifest. The arm64 manifest has a different
digest. List both with:

```sh
docker manifest inspect --verbose \
  registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain
```

## Limitations

- The toolchain is fixed at Leap 15.6 and DAPS 4.0 beta 18. A project that
  depends on older DAPS behavior can differ, so build the branch with the image
  that matches it.
- `git` is installed but has no credentials. Do not expect `git fetch` or
  `git push` from inside the container.
- The image validates and builds. It does not review language, which is what the
  skills in this repository are for.

## References

- Container project and package sources:
  [Documentation:Containers](https://build.opensuse.org/project/show/Documentation:Containers)
- CI workflows and actions that use these images:
  [openSUSE/doc-ci](https://github.com/openSUSE/doc-ci)
- Language and style rules used by the review skills:
  [SUSE Documentation Style Guide](https://documentation.suse.com/style)
- Overview of this repository: [README.md](../../../README.md)
