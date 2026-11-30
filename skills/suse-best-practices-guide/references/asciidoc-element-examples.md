# Copy-Ready AsciiDoc Element Examples for SUSE Best Practices Guides

This file holds copy-ready snippets for the elements covered by `SKILL.md` and
`references/asciidoc-conventions.md`. Use it when you need working markup rather
than a rule. Replace the example titles, IDs, and file names with real values.

Rules and conventions are in `references/asciidoc-conventions.md`, and DC file
and `docinfo.xml` rules are in `references/dc-and-docinfo.md`. Language and
tone are covered by the `suse-documentation-style` skill.

## Document config (DC) file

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

Build with:

```text
daps -d DC-SBP-<name> html
```

Every setting, and the checks that apply to it, are in
[`dc-and-docinfo.md`](dc-and-docinfo.md).

## Document header and attributes

```asciidoc
:docinfo:

// Article ID: base for the revhistory ID in docinfo.xml
[#art-sbp-<name>]

// Reusable values
:sles: SUSE Linux Enterprise Server
:sles_version: 16.0

= Best Practices for <Topic>
```

## Root document template

```asciidoc
:docinfo:

[#art-sbp-<name>]

:sles: SUSE Linux Enterprise Server
:sles_version: 16.0

= Best Practices for <Topic>

This abstract is a factual answer nugget of 40 to 80 words.
It states what the guide covers and why the reader benefits.

== Introduction

Introductory information directly after the abstract, not in its own section.

// Section files are optional: use them only for a split guide.
include::section-one.adoc[]

include::section-two.adoc[]

== More information

* https://documentation.suse.com/[SUSE documentation]
```

When the guide has a `docinfo.xml`, the abstract and the disclaimer live in its
`<abstract>` element instead of the body. See
[`dc-and-docinfo.md`](dc-and-docinfo.md).

An unsplit guide is more common: write the top-level sections inline, in place
of the two `include::` lines.

## docinfo.xml

The file is an info fragment, not a complete XML document. Do not wrap it in a
root element. This is a shortened version; the full template with all comments
is [`adoc/template-sbp-docinfo.xml`](https://github.com/SUSE/suse-best-practices/blob/main/adoc/template-sbp-docinfo.xml).

```xml
<dm:docmanager xmlns:dm="urn:x-suse:ns:docmanager">
  <dm:bugtracker>
    <dm:url>https://github.com/SUSE/suse-best-practices/issues/new</dm:url>
    <dm:product>GUIDE NAME FOR BUG REPORTS</dm:product>
  </dm:bugtracker>
</dm:docmanager>

<meta name="series">Best Practices</meta>

<meta name="category">
  <phrase>SAP</phrase>
</meta>

<meta name="task">
  <phrase>Installation</phrase>
  <phrase>High Availability</phrase>
</meta>

<meta name="title">SHORT DOCUMENT TITLE</meta>
<meta name="description">ONE-SENTENCE DESCRIPTION OF THE GUIDE</meta>
<meta name="social-descr">ULTRA-SHORT DESCRIPTION</meta>

<meta name="productname">
  <productname version="16.0">SUSE Linux Enterprise Server</productname>
</meta>

<meta name="platform">SUSE Linux Enterprise Server 16.0</meta>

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

<revhistory xml:id="rh-art-sbp-NAME">
  <revision>
    <date>2026-01-31</date>
    <revdescription>
      <para>First published version.</para>
    </revdescription>
  </revision>
</revhistory>

<abstract>
  <para>
    This abstract is a factual answer nugget of 40 to 80 words.
    It states what the guide covers and why the reader benefits.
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

The order of the blocks, the controlled category and task lists, the metadata
limits, and the `rh-` prefix rule are in
[`dc-and-docinfo.md`](dc-and-docinfo.md).

## Sections

```asciidoc
= Document Title

== Level 1 Section Title

=== Level 2 Section Title

==== Level 3 Section Title
```

## Lists

### Itemized list

```asciidoc
The following operating systems are supported:

* Linux, Kernel 2.4 and newer
* FreeBSD 7 and newer
```

### Ordered list

```asciidoc
Before installing, make sure of the following:

. The network connection is configured.
. The latest security updates are installed.
```

### Variable list

```asciidoc
This guide has several parts:

Installation:: Learn about installation and initial configuration.
System:: Understand the system components.
```

## Procedures

```asciidoc
[.procedure]
.Procedure: Install the package
. Open a terminal.
. Run the following command:
+
[source,bash]
----
zypper install package-name
----
. Verify the installation.
```

## Admonitions

```asciidoc
[WARNING]
.Do not interrupt creation of file systems
====
Creating a file system can take multiple hours.
Interrupting this process results in a corrupt file system.

Wait until formatting has finished.
====

[NOTE]
.Availability
====
This option is available as of the stated release.
====
```

## Code, commands, and verbatim blocks

```asciidoc
[source,bash]
----
> zypper install package-name
----

[source,bash,subs="+attributes"]
----
{prompt_root}systemctl restart {servicename}
----
```

## Cross-references and identifiers

```asciidoc
[#sec-install-yast]
== Installing with YaST

See <<sec-install-yast>> for details.

[#fig-install-yast-language]
.Language selection
image::install-language.png[Language selection in YaST,600]
```

## Links

```asciidoc
Ask questions on https://example.com[the example site].

For background, see https://documentation.suse.com/sles/16/html/SLES-all/book-sles.html[SUSE Linux Enterprise Server].
```

## Figures and images

```asciidoc
.An interesting picture
[#fig-picture]
image::sunset.png[A cat chasing Geeko,400]
```

## Tables

```asciidoc
[#tab-file-system-maximums]
.File system maximums
[cols="1,1", options="header"]
|===
| File system | Maximum file size
| Ext2 (1 kB block size) | 16 GB
| Ext3 (1 kB block size) | 32 GB
|===
```

## Keys and user interface items

```asciidoc
Press kbd:[Ctrl+S] to save the file.

Press kbd:[Print Screen] to take a screenshot.

Press btn:[OK] to confirm your choice.

Select menu:File[Save] to save.

Select menu:View[Zoom > Reset] to reset the zoom.
```

## Question and answer

```asciidoc
[qanda]
.Example of a question and answer section
How can I check whether the product was installed correctly?::
Open the log file.
Look for entries starting with `Failed`.

Why does the error occur during installation?::
There is less than 4 GB of space on the selected partition.
```

## Glossaries

```asciidoc
[glossary]
== Glossary

[glossary]
AsciiDoc:: A lightweight markup language for structured plain-text documents.
DocBook:: An XML markup language for structured technical documentation.
```

## Comments

```asciidoc
// A single-line comment, removed from the rendered output.

////
A longer block comment.
It can span multiple lines.
////
```

## Callouts

```asciidoc
[source]
----
color white/blue black/light-gray <1>
default 0 <2>
----
<1> Colors of the boot loader menu.
<2> Defines the preselected option.
```

## Includes and entities

Shared attribute, entity, and legal files are always included by reference.
Section files, such as `section-one.adoc`, are used only when the guide is
split.

```asciidoc
include::section-one.adoc[]

// Shared attributes and product names
include::../common/entities.adoc[]
```

## Profiling

```asciidoc
ifeval::["{os}" == "sles"]
Note that the update repository is available only after registration.
endif::[]
```

## Complete minimal guide

```asciidoc
:docinfo:

[#art-sbp-example-topic]

= Best Practices for Example Topic

This abstract is a factual answer nugget of 40 to 80 words.
It states what the guide covers and why the reader benefits.

== Introduction

Introductory information directly after the abstract, not in its own section.

[#sec-prerequisites]
== Prerequisites

The following requirements must be met:

* The system is registered.
* The latest updates are installed.

[#sec-configuration]
== Configuration

Set the options in `/etc/example.conf`, then restart the service.

== More information

* https://documentation.suse.com/[SUSE documentation]
```

## Review note

These snippets show correct markup only. Judge completeness, structure, and
wording with `suse-documentation-style` and the rules in
`references/asciidoc-conventions.md`. The DC file and `docinfo.xml` rules are in
`references/dc-and-docinfo.md`.
