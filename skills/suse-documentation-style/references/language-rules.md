# SUSE Documentation Language Rules (Detailed Reference)

This file expands on the language-only rules in `SKILL.md` with examples. It is
the long-form version of the style guidance and excludes all markup and
formatting syntax (AsciiDoc, DocBook, or otherwise). For authoritative rules,
consult [documentation.suse.com/style](https://documentation.suse.com/style).

The intent throughout is the same for content written for any target:
documentation must be clear and objective for a technical reader, and easy to
translate for a global audience.

## Spelling, language, and terminology

- **American English.** Spell *organize*, *color*, *center*, and *recognize*
  with American forms. For verbs ending in *-ise* or *-ize*, use *-ize*.
- **Terminology consistency.** Use one term per concept across the whole book.
  Introduce a term the first time, then reuse it. Do not substitute synonyms for
  variety in technical prose:
    - *Use "package" consistently; do not switch to "module" or "component."*
- **Product names.** Use the official SUSE spelling exactly, and never precede a
  product name with an article:
    - *Install SUSE Manager.* Not *Install the SUSE Manager.*
    - *Use openSUSE.* Not *Use the openSUSE.*
- **New terms.** Define a new or unfamiliar term at first use, then reuse the
  short form:
    - *The configuration file of the cluster node (the node configuration) is
      edited to …*
    - Use *the node configuration* in all later references.
- **Technical terms are not jargon.** *container*, *inode*, and *snapshot* are
  acceptable in the correct context.

## Tone and voice

- **Professional and objective.** State facts. Do not sell the product.
    - *SUSE Manager provisions servers automatically.*
    - Not *Amazingly, SUSE Manager makes server provisioning effortless and
      instant!*
- **Avoid jargon and slang.**
    - *nuke* / *blow away* → *delete* / *remove*
    - *out of the box* → *by default* or *without additional configuration*
    - *under the hood* → *internally*
- **Avoid humor, irony, and cultural references.** They do not translate and can
  exclude readers.
- **Contractions.** Use common contractions (*don't*, *it's*, *we'll*) but be
  consistent within a document:
    - Use *cannot*, not *can't*, if *cannot* already appears later in the text;
      otherwise a contraction is fine.
- **Be direct.** Replace hedging words with statements:
    - *You can optionally set a timeout.* → *Set a timeout.*
    - *The user might notice a warning.* → *A warning appears.*
- **Second person.** Address the reader as *you*, but do not overuse it:
    - *Install the package on the system.* Not *Install the package on your
      system.*
- **Active voice.** Prefer the active voice. Use the passive only when the
  object or result is more important than the performer, or when the performer is
  unknown:
    - *The service reads the configuration file at start-up.* (active)
    - *A Samba server must be configured in the network.* (passive is correct:
      the emphasis is on the server)
- **Recommendations.** Start with *We recommend*:
    - *We recommend that you register the system first.*
    - Not *It is recommended that the system is registered first.*
- **Cross-references in prose.** Start with *For more information (about), see*:
    - *For more information about registration, see …*
- **No absolutes.** Avoid *always*, *never*, and exaggerations. State the actual
  condition.

## Clarity and concision

- **Every sentence adds content.** Cut filler such as *in order to* → *to*,
   *in the event that* → *if*, *it is necessary to* → the action verb.
- **Lead with the point.** Put the most important statement first.
- **Lead sections with an answer or overview.** Open a section with a short
  paragraph that states its focus before the details.
- **Multi-word nouns: maximum three words.**
    - *the configuration file of the cluster node*: preferred over a longer
      compound.
    - *a read-only file system*: hyphenate an established compound modifier.
    - Do not shorten or hyphenate names you must not change, such as product
      names, command names, and interface labels.
- **Paragraphs.** One topic per paragraph, opened by a topic sentence, six
  sentences or fewer. Split a paragraph that drifts to a second topic.

## Sentence structure and phrasal verbs

- **Prefer precise single-word verbs over phrasal verbs.**
    - *carry out* → *perform* or *run*
    - *figure out* → *determine*
    - *put together* → *assemble*
    - *look into* → *investigate*
- **Keep established phrasal verbs.** Some are the technical term and have no
  single-word replacement: *log in*, *set up*, *shut down*, *back up*.
- **Tense.** Use the present tense for current, established software behavior,
   and keep it consistent:
    - *The service starts automatically after a reboot.*
- **Parallel structure.** Keep list items and sentence elements parallel in form.
- **Sentence length.** Use 25 words or fewer in running text.
- **Step length.** Use 20 words or fewer in a procedure step; readers scan while
  they work.
- **One instruction per step.** Use the imperative, and describe two actions in
  one step only if they happen at the same time or one follows immediately from
  the other.
- **No "must" with an imperative.** Write *Before you remove the disk, unmount the
  file system*, not *Before you remove the disk, you must unmount the file
  system*. Keep *must* for safety-critical instructions only.
- **Parentheses.** Avoid them. If one is necessary, put it at the end of the
  sentence, and never nest parentheses.
- **Objective before action.** *To save the settings, click OK.*
- **No sentence-final prepositions.** Restructure the sentence instead.

## Pronouns

- **Unambiguous reference.** Use a pronoun only when its noun is clear. If two
  nouns could be the antecedent, repeat the noun.
- **No "this" or "it" for a whole sentence.** Name the thing you mean:
    - *The service reads the file at start-up. This behavior prevents changes at
      runtime.*
    - Not *The service reads the file at start-up. This prevents changes at
      runtime.*
- **No empty "it".** Write *The installation takes 10 minutes*, not *It takes 10
  minutes to install*.

## Verbs

- **Names are not verbs.** Do not use a product, command, or user interface label
  as a verb:
    - *Use rsync to copy the directory.* Not *Rsync the directory.*
- **Do not nominalize the action.** Use a verb instead of an action noun:
    - *Before you remove the disk, unmount the file system.*
    - Not *Before the removal of the disk, perform an unmount of the file
      system.*
- **Keep "that".** After *make sure*, *note*, and *verify*, keep the conjunction:
    - *Make sure that the service is running.* Not *Make sure the service is
      running.*

## Headings and titles

- **Short and consistent.** A heading group in one chapter should follow one
  pattern.
- **No colons in headings or titles.**
    - *Installing software* is correct.
    - *Installation: getting started* is wrong.
- **Descriptive sections use a noun; task sections use a gerund.**
    - *Concepts of software* (noun, descriptive)
    - *Installing software* (gerund, task)
- **Acronyms in headings.** Do not put an acronym and its expansion in the same
   heading. Use the acronym in the heading if the term is commonly known, then
  expand it the first time it appears in the text, then use the acronym for the
  rest of the section.
- **Capitalization.**
    - **Sentence case** for all headings and titles in the body: *Ceph core
      components*. Capitalize only the first word and proper nouns.
    - **Title case** only for document-level titles (books, articles),
      following the Chicago Manual of Style: capitalize first and last words;
      lowercase articles, short prepositions, and certain conjunctions.

## Punctuation

- **Articles.**
    - Do not drop an article to shorten a sentence: *Edit the /etc/hosts file*,
      not *Edit file /etc/hosts*.
    - Do not use an article before a noun made specific by an identifier:
      *See step 3*, not *See the step 3*.
    - In a series, repeat the article when a modifier applies to only one item:
      *Restart the new services, timers and sockets* (all new), but
      *Restart the new services, the timers and the sockets* (only the services
      are new).
- **Commas.**
    - No comma before the conjunction in a simple series:
      *Register the system, modules and extensions*.
    - Set off *for example* and *that is* with commas: *for example, install the
      package, that is, update the system*.
    - Use a comma after an introductory phrase: *Before using the tool, configure
      a connection.*
- **Colons.** Capitalize the next word only if it is a proper noun or a full
   sentence:
    - *Error message: The system could not connect.* (full sentence, capital)
    - *Server roles: file server, Web server and database server.* (not a full
      sentence, lowercase)
- **Dashes.**
    - En dash for number ranges: *pages 5–10*.
    - Em dash for asides, with no surrounding spaces, used sparingly.
- **Hyphens.**
    - Hyphenate a compound modifier before a noun, not after it: *the upper-left
      corner*, but *the corner in the upper left*.
    - Add a hyphen when a prefix and a word share a letter: *shell-like*.
      Double-e prefixes usually do not (reelected, preempted).
    - Do not hyphenate after *very* or *-ly* adverbs: *a very good time*.
- **End punctuation.** End sentences with a period; avoid exclamation marks.
- **Quotation marks.** Use quotation marks only for a quotation from a source.
  Do not use them for code, user interface elements, or irony; use markup for
  those. Avoid single quotation marks. A period or comma goes inside the closing
  quotation mark. Use one style consistently (straight or typographic):
    - *“Suds may froth,” the sign reads.*
- **Semicolons.** Avoid semicolons to join sentences. Use them only in place of
  commas in a very complicated series.
- **Slashes.** Do not use slashes except in standard technical terms such as
  *TCP/IP* or *client/server*. Do not put spaces around a slash.

## Abbreviations, acronyms, and units

- **Abbreviations.** Avoid in general; do not pluralize them unless they are
  acronyms or initialisms.
- **Acronyms.** Expand in parentheses at first use, and at least once per major
  section:
    - *The network file system (NFS) protocol …* Then use *NFS* for the rest of
      the section.
    - Pluralize with a lowercase *s* or *es* and no apostrophe: *CDs*,
      *BIOSes*. Do not use *CD's*.
    - Avoid the possessive of an acronym: *the XML specification*, not *the
      XML's specification*.
- **Latin abbreviations.** Write *that is* and *for example*; do not use *i.e.*
   and *e.g.* The one exception is *etc.*
- **Units.** Common unit abbreviations are allowed; follow standard forms (for
  example, GB, MB, KB).

## Possessives and prefixes

- **Acronyms and trademarks.** Do not use the possessive of an acronym or a
  trademark: *the XML specification*, not *XML's specification*.
- **Inanimate objects.** Avoid possessives of inanimate objects; use *of* or
  restructure.
- **Prefixes.** Add a hyphen after a prefix only to prevent a misreading:
    - *re-create* (create again) differs from *recreate* (take part in an
      activity).
    - *subpackage*, not *sub-package*.

## Numbers and measurements

- Write integers 0 through 9 as words; use numerals for all other numbers:
   *three nodes*, *22 nodes*.
- **With an abbreviated unit, always use a numeral and a space before the unit:**
   *20 GB*, *5 MB/s*. Use a non-breaking space so a number and unit stay
   together.
- **Percentages:** use *%* with a number and no space: *75%*, written *at 75%
   usage*.
- Use numerals in measurements even where the integer is small: *2 GB* rather
   than *two GB*, but *two nodes* is acceptable without a unit.

## Names of example items

Use the standard SUSE placeholders so examples are recognizable, reusable, and
non-conflicting:

- **Domains:** `example.com` and `example.org`.
- **Hosts:** names from the solar system, starting with `sun` for the main
  system and continuing with planets such as `earth` or `mars`.
- **IPv4:** addresses from the `192.168.255.x` range (replace the last `0`).
- **IPv6:** addresses from the `2001:0db8::/32` range.
- **Users:** open-source mascots such as Tux, Wilber, Foxkeh, Konqi, and Duke.
- **Files and paths.**
    - Use forward slashes under Linux and a trailing slash for a directory:
      `/etc/YaST2/` (directory) versus `/etc/YaST2/control.xml` (file).
    - Start an absolute path with a leading slash. Use backward slashes and no
      leading slash only when describing a Windows file system.
    - Preserve case exactly; most Linux file systems are case-sensitive.
    - Capitalize file extensions in compound words: *PDF file*, *CSV file*.

## User interface wording

- **Use the label.** Refer to a user interface item by its label, capitalized
  exactly as in the interface.
- **No trailing punctuation.** Do not add *…* or *:* to a label.
- **Prefer the plain form.** Write *click OK*, not *click the OK button*. Name
  the item type only when a complex dialog makes it necessary.

## Trademarks

- **No trademarks in headings.**
- **SUSE marks.** Use ®, ™, or ℠ only for SUSE products.
- **Third-party marks.** Mark a third-party trademark or service mark with an
  asterisk (*).
- **Grammar.** Never use a trademark as a verb or in the possessive.

## Inclusiveness and accessibility

- **Do not indicate gender.** Use the plural form so *they* works, and fall back
   on *he or she* only when the plural cannot.
- **Follow inclusive naming.** Check the Inclusive Naming Initiative word lists
  and SUSE's terminology database when choosing names for products, commands, and
  features.
- **Images.** Provide an alt description that states the essential content and
  function, not *screenshot of settings* but *The settings screen showing the
  notifications option enabled*.
- **Table cells.** When no data applies, write *N/A* or *Not applicable* rather
   than leaving the cell empty.

## Global audience and translation

- **Short sentences.** Target 25 words or fewer per sentence.
- **Consistent phrasing.** Use the same wording for repeated tasks to maximize
  translation-memory reuse.
- **International examples.** Avoid country-specific names, currencies, address
  formats, and culturally specific references; use the international placeholders
  in the section above.
- **Do not break sentences with list items.** Finish the sentence, then open the
  list:
    - Incorrect: *You can start the update with -a, -z, and -b.*
    - Correct: *To start the system update, you can use the following commands:
      -a, -z, and -b.*
- **Do not insert hard line breaks inside a sentence** in a way that splits a
  translation string.
- **Plain language.** Simpler prose helps non-native speakers and reduces
  translation cost.

## Source

This reference summarizes and expands the language section of the SUSE
Documentation Style Guide. When a rule is not covered here or seems unclear,
consult [documentation.suse.com/style](https://documentation.suse.com/style) as
the authoritative source.
