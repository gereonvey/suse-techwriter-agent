# Copy-Ready DocBook Element Examples for SUSE Product Documentation

This file holds copy-ready snippets for the elements covered by `SKILL.md` and
`references/docbook-conventions.md`. Use it when you need working markup rather
than a rule. Replace the example text, IDs, and file names with real values.

Rules, IDs, and conventions are in `references/docbook-conventions.md`. Language
and tone are covered by the `suse-documentation-style` skill.

All snippets use the GeekoDoc namespace and DocBook 5.2.

## Document config (DC) file

```text
MAIN="MAIN.example.xml"
ROOTID=book-administration

## Profiling
PROFOS="sles"
```

Build and validate:

```text
daps -d DC-<bookname> validate
daps -d DC-<bookname> html
```

## Minimal book skeleton

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!ENTITY % entities SYSTEM "generic-entities.ent">
%entities;
<book xmlns="http://docbook.org/ns/docbook" version="5.2"
      xml:id="book-example">
 <title>Example Guide</title>
 <info>
  <productname>SUSE Linux Enterprise Server</productname>
  <productnumber>16</productnumber>
 </info>
 <xi:include xmlns:xi="http://www.w3.org/2001/XInclude" href="preface.xml"/>
 <xi:include xmlns:xi="http://www.w3.org/2001/XInclude" href="chapter-example.xml"/>
 <xi:include xmlns:xi="http://www.w3.org/2001/XInclude" href="gfdl.xml"/>
</book>
```

## Minimal article skeleton

```xml
<article xmlns="http://docbook.org/ns/docbook" version="5.2"
         xml:id="art-example">
 <title>Example Release Notes</title>
 <info>
  <productname>SUSE Linux Enterprise Server</productname>
  <productnumber>16</productnumber>
  <abstract><para>A 40–80 word summary.</para></abstract>
 </info>
 <section xml:id="sec-example">
  <title>Example Section</title>
  <para>Introductory paragraph.</para>
 </section>
</article>
```

## Chapter and sections

```xml
<chapter xml:id="cha-example">
 <title>Example Chapter</title>
 <info>
  <abstract><para>A 40–80 word summary of the chapter.</para></abstract>
 </info>
 <para>Introduction directly after the abstract.</para>
 <sect1 xml:id="sec-topic">
  <title>Topic</title>
  <para>Introductory paragraph.</para>
  <sect2 xml:id="sec-topic-detail">
   <title>Detail</title>
   <para>…</para>
  </sect2>
 </sect1>
</chapter>
```

## Revision history

```xml
<revhistory xml:id="rh-use-rootid">
 <revision><date>YYYY-MM-DD</date>
  <revdescription />
 </revision>
</revhistory>
```

## Structural elements
```xml
<part xml:id="part-administration">
 <title>Administration</title>
 <chapter xml:id="cha-example">
  <title>Example Chapter</title>
  <para>…</para>
 </chapter>
</part>

<preface xml:id="pre-example">
 <title>About This Guide</title>
 <para>…</para>
</preface>

<appendix xml:id="app-example">
 <title>Example Appendix</title>
 <para>…</para>
</appendix>
```

## Admonitions

```xml
<warning>
 <title>Do not interrupt creation of file systems</title>
 <para>
  Creating a file system can take multiple hours.
  Interrupting this process results in a corrupt file system.
 </para>
 <para>
  Wait until formatting has finished.
 </para>
</warning>

<note>
 <title>Availability</title>
 <para>This option is available as of the stated release.</para>
</note>
```

## Product and application names

```xml
<phrase role="productname">LibreOffice</phrase> is an office suite.
```

## Command-line input and output

```xml
<para>To start LibreOffice Writer, use <command>loffice --writer</command>.</para>

<screen><prompt>tux &gt; </prompt><command>ls /</command>
bin   dev   lib   mnt   proc  sbin  sys  usr
boot  etc   lib64 mounts root  srv   tmp  var</screen>

<para>Execute <command>ls <replaceable>DIRECTORY</replaceable></command>.</para>
```

## Callouts

```xml
<screen>color white/blue black/light-gray <co xml:id="co-color"/>
default 0 <co xml:id="co-default"/></screen>
<calloutlist>
 <callout arearefs="co-color"><para>Colors of the boot loader menu.</para></callout>
 <callout arearefs="co-default"><para>Defines the preselected option.</para></callout>
</calloutlist>
```

## Cross-references

```xml
<para>See <xref linkend="sec-topic"/> for details.</para>
```

## Index entries

```xml
<indexterm><primary>file system</primary><secondary>creating</secondary></indexterm>
```

## Emphasis

```xml
<emphasis>italics</emphasis> and <emphasis role="bold">bold</emphasis>
```

## Links

```xml
<link xlink:href="https://www.example.org/"/>
```

## Figures

```xml
<figure xml:id="fig-picture">
 <title>An interesting picture</title>
 <mediaobject>
  <imageobject role="fo">
   <imagedata fileref="picture.eps" width="80%" format="EPS"/>
  </imageobject>
  <imageobject role="html">
   <imagedata fileref="picture.png" width="80%" format="PNG"/>
  </imageobject>
  <textobject role="description"><phrase>Cat chasing Geeko</phrase></textobject>
 </mediaobject>
</figure>
```

## Tables

```xml
<table xml:id="tab-example">
 <title>File system maximums</title>
 <tgroup cols="2">
  <thead>
   <row><entry>File system</entry><entry>Maximum size</entry></row>
  </thead>
  <tbody>
   <row><entry>Ext4</entry><entry>16 TB</entry></row>
  </tbody>
 </tgroup>
</table>
```

## Lists

```xml
<itemizedlist>
 <listitem><para>Linux</para></listitem>
 <listitem><para>FreeBSD</para></listitem>
</itemizedlist>

<variablelist>
 <varlistentry>
  <term>Installation</term>
  <listitem><para>Learn about installation.</para></listitem>
 </varlistentry>
</variablelist>
```

## Procedures

```xml
<procedure xml:id="pro-example">
 <title>Example of a procedure</title>
 <para>To add a new user, perform the following steps:</para>
 <step><para>In the YaST window, click <guimenu>User and group management</guimenu>.</para></step>
 <step>
  <para>Click <guimenu>Add</guimenu>.</para>
  <substeps>
   <step><para>Choose a user name.</para></step>
  </substeps>
 </step>
</procedure>
```

## Question and answer

```xml
<qandaset>
 <qandaentry>
  <question><para>How can I check the installation?</para></question>
  <answer><para>Open the log file and look for <literal>Failed</literal>.</para></answer>
 </qandaentry>
</qandaset>
```

## Keys and user interface items

```xml
<para>Press <keycombo><keycap function="control"/><keycap>S</keycap></keycombo>.</para>

<para>Press <keycap>Print Screen</keycap>.</para>

<para>Click <guimenu>Open</guimenu>.</para>

<para>Select <menuchoice><guimenu>File</guimenu><guimenu>Save</guimenu></menuchoice>.</para>
```

## Glossaries

```xml
<glossary>
 <title>Glossary</title>
 <glossentry xml:id="gl-docbook">
  <glossterm>DocBook</glossterm>
  <glossdef><para>An XML markup language for technical documentation.</para></glossdef>
 </glossentry>
 <glossentry xml:id="gl-xml">
  <glossterm>XML</glossterm>
  <glosssee linkend="gl-docbook"/>
 </glossentry>
</glossary>
```

## Profiling

```xml
<phrase os="sles;sled">Note that the update repository requires registration.</phrase>
```

## Remarks, comments, entities, and includes

```xml
<remark role="needinfo">tux (2026-01-31): confirm the option name</remark>

<!-- An internal note; never contains a double hyphen. -->

<!ENTITY % entities SYSTEM "generic-entities.ent">
%entities;

<xi:include xmlns:xi="http://www.w3.org/2001/XInclude" href="chapter-example.xml"/>
```

## Complete minimal book

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!ENTITY % entities SYSTEM "generic-entities.ent">
%entities;
<book xmlns="http://docbook.org/ns/docbook" version="5.2"
      xml:id="book-example">
 <title>Example Guide</title>
 <info>
  <productname>SUSE Linux Enterprise Server</productname>
  <productnumber>16</productnumber>
  <abstract><para>A 40–80 word summary of the book.</para></abstract>
 </info>
 <preface xml:id="pre-example">
  <title>About This Guide</title>
  <para>…</para>
 </preface>
 <chapter xml:id="cha-example">
  <title>Example Chapter</title>
  <para>Introductory paragraph.</para>
  <sect1 xml:id="sec-topic">
   <title>Topic</title>
   <para>…</para>
  </sect1>
 </chapter>
 <glossary xml:id="gl-example">
  <title>Glossary</title>
  <glossentry xml:id="gl-docbook">
   <glossterm>DocBook</glossterm>
   <glossdef><para>An XML markup language for technical documentation.</para></glossdef>
  </glossentry>
 </glossary>
 <appendix xml:id="app-example">
  <title>Example Appendix</title>
  <para>…</para>
 </appendix>
</book>
```

## Review note

These snippets show correct markup only. Judge completeness, structure, and
wording with `suse-documentation-style` and the rules in
`references/docbook-conventions.md`.
