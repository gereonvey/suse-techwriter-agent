---
name: suse-documentation-style
description: Reviews technical documentation for grammar, clarity, terminology consistency, and the formal, objective tone of SUSE documentation. It is language-only: it ignores markup and formatting syntax such as AsciiDoc or DocBook. Use to review prose for technical precision, professional tone, and style-guide compliance, alongside suse-product-documentation (DocBook books and articles) or suse-best-practices-guide (AsciiDoc Best Practices articles) when a document also needs structure or markup review.
---

# SUSE Documentation Style Review (Language and Tone)

This skill reviews technical documentation text against the language and tone
standards of the SUSE Documentation Style Guide. It checks grammar, word choice,
sentence structure, terminology, and overall voice.

This skill is **language-only**. It deliberately does **not** evaluate, change,
or recommend any markup or formatting syntax (AsciiDoc, DocBook, or otherwise).
For structural and formatting checks, use `suse-product-documentation` for
DocBook books or `suse-best-practices-guide` for AsciiDoc articles. If a language
and a formatting issue overlap, report the language issue and leave the formatting
decision to the format skill.

## Choose the right format and skill

This skill handles the wording in any format. The *format* and the *markup* are
covered by one of two companion skills:

| You are writing | Format | Use this skill |
| --- | --- | --- |
| Product documentation in DocBook: books, guides, release notes, and Smart Docs assemblies | DocBook | `suse-product-documentation` for structure and markup, plus this skill for language |
| A **Best Practices** paper or other short AsciiDoc article | AsciiDoc | `suse-best-practices-guide` for structure and markup, plus this skill for language |
| Any text, in any format, for language, grammar, tone, and terminology | Format-agnostic | **suse-documentation-style** (this skill) |

Rule of thumb: **match the format and toolchain the project already uses**; the
length of the document alone does not decide. **DocBook project →
`suse-product-documentation`**; **AsciiDoc Best Practices →
`suse-best-practices-guide`**; **words, not markup → this skill**. The format
skills and this skill run together: they judge layout and markup, this skill
judges the prose.

### Running the skills together

- Run the format skill first. Fix structure and markup before polishing prose,
  so that language work is not spent on sections that move.
- Then run this skill on the text.
- Re-run the format skill if a language fix changes a heading, title, or link
  text, because those changes can affect identifiers and cross-references.
- Keep handoffs explicit. Both directions are described in the review output
  format below.

## How to run a review

1. Read the text being reviewed end to end before flagging anything.
2. Apply the checks below, in order.
3. For each finding, report it using the **Review output format** below.
4. Classify each finding as an **error**, a **warning**, or a **suggestion**
   (see **Review output format**).
5. Reconcile terminology and capitalization across the whole text so the text
   stays consistent; one section is only correct if it matches the others.
6. For long text or an exhaustive check, load `references/language-rules.md` for
   the full rule set with extended examples.
7. For any style choice not covered here, consult
   [documentation.suse.com/style](https://documentation.suse.com/style).

## Language, spelling, and terminology

- Write in **American English**. Where a word has different American and British
  spellings, use the American variant. For verbs that end in *-ise* or *-ize*
  (for example, *localise*/*localize*), use the *-ize* form.
- Check uncertain spellings against Merriam-Webster.
- Keep **terminology consistent** across the whole text. Use the same word for
  the same thing, and introduce a term at first use before reusing it.
- Spell **product names exactly as SUSE spells them** (see the SUSE terminology
  database, TermWeb, and the official product names). Never put an article in
  front of a product name. When in doubt, use the official spelling and confirm
  with Marketing.
- A technical term is not jargon. Terms such as *container*, *inode*, or
  *snapshot* are acceptable in context; if a term is new to the audience,
  define it at first use.

## Tone and voice

- Keep the tone **professional, objective, and precise**. Avoid marketing
  hyperbole, enthusiasm, and colloquialisms.
- Avoid **jargon and slang**:
   - *nuke* / *blow away* → *delete* / *remove*
   - *out of the box* → *by default* or *without additional configuration*
   - *under the hood* → *internally*
- Avoid **humor, irony, and cultural references** (films, sports, holidays);
  they rarely translate and can exclude readers.
- **Contractions** are allowed when common (*don't*, *it's*, *we'll*), but be
  consistent: do not mix *can't* and *cannot* in the same text.
- Be **direct**. When you give an instruction, avoid hedging words such as
  *should* or *could*; state what happens or what the user must do.
- Use the **second person** (*you*) to address the reader, but do not overuse
  *you* or *your*. The imperative usually implies the reader: *Install the
  package on the system*, not *Install the package on your system*.
- Where possible, use the **active voice**. Use the passive only when the object
  or result matters more than the performer, or when the performer is unknown.
- When you give a recommendation, start with **We recommend**. Do not write
  *It is recommended*.
- To point to another part of the document, start with **For more information
  (about), see**.
- Avoid **absolute claims** about the product (*always*, *never*, *effortless*).

## Clarity and concision

- Every sentence must add real content. Remove words that contribute nothing.
- **Shorten multi-word nouns** to a maximum of three words. If a string is
  longer, use a preposition (*the configuration file of the cluster node*),
  define a short form once and reuse it, or hyphenate an established compound
  (*a read-only file system*). Do not shorten or hyphenate a name you must not
  change, such as a product name, command name, or UI label.
- **Lead with the key point.** Put the most important information first.
- **Lead each section with a direct answer** when one exists; do not bury the key
  information at the end.
- Keep paragraphs to **one topic**, opened by a topic sentence, and no longer
  than **six sentences**. If a paragraph covers a second topic, start a new
  one.
- Write in **plain language**: concise sentences, no unnecessary jargon. This
  serves non-native speakers and makes translation more reliable.

## Sentence structure and headings

- Prefer a **precise single-word verb** over a phrasal verb:
  - *carry out* → *perform* or *run*
  - *figure out* → *determine*
  - *look into* → *investigate*
- Some phrasal verbs are the established technical term and have no single-word
  replacement (*log in*, *set up*, *shut down*, *back up*). Keep them.
- Use the **present tense** for established, current behavior of the software;
  keep tense consistent across the text.
- In a **procedure step**, keep sentences to **20 words or fewer**; readers scan
  while they work.
- Write **one instruction per step**, in the imperative. Combine two actions in
  one step only if they happen at the same time or one follows immediately from
  the other.
- Do not combine *must* with an imperative: *Before you remove the disk, unmount
  the file system*, not *Before you remove the disk, you must unmount the file
  system*. Keep *must* only for safety-critical instructions.
- Avoid **parentheses**. If one is unavoidable, move it to the end of the
  sentence, and never nest parentheses.
- State the **objective before the action**: *To save the settings, click OK*.
- Do not end a sentence with a **preposition**.
- **Headings** must be short, patterned the same way within a chapter, and free
  of colons. Use a noun form for descriptive sections (*Concepts of software*)
  and a gerund for tasks (*Installing software*). Never put both an acronym and
  its expansion in the same heading.
- Use **sentence case** for headings and titles within the body; capitalize only
  the first word and proper nouns (*Ceph core components*). Use **title case**
  only for document-level titles (book, article), following the Chicago Manual of
  Style.

## Pronouns

- Use a pronoun only when the noun it replaces is unambiguous. If two nouns could
  be the antecedent, repeat the noun.
- Do not start a sentence with *this*, *that*, *these*, or *it* to refer to the
  whole of the previous sentence. Name the thing you mean: *The service reads the
  file at start-up. This behavior prevents changes at runtime.*
- Do not use *it* as an empty subject: *The installation takes 10 minutes*, not
  *It takes 10 minutes to install*.

## Verbs

- Do not use a product name, command name, or user interface label as a verb:
  *Use rsync to copy the directory*, not *Rsync the directory*.
- Describe the action with a verb; do not turn it into a noun: *Before you remove
  the disk, unmount the file system*, not *Before the removal of the disk,
  perform an unmount of the file system*.
- Keep the conjunction *that* after *make sure*, *note*, and *verify*: *Make sure
  that the service is running*.

## Punctuation

- **Articles:** Do not drop an article to make a sentence shorter
  (*Edit the /etc/hosts file*, not *Edit file /etc/hosts*). Do not use an article
  before a noun that is already made specific by an identifier (*See step 3*).
  In a series, repeat an article when a modifier applies only to the first item.
- **Commas:** Separate a series of three or more items, but do not add a comma
  before the conjunction in a simple series. Set off *for example* and *that is*
  with commas. Put a comma after an introductory phrase.
- **Colons:** Capitalize the word after a colon only when it is a proper noun or
  the start of a complete sentence. Do not use colons in headings or titles.
- **Dashes:** Use an en dash between numbers in a range in a table or figure.
  Use an em dash for punctuation, with no surrounding spaces, and use it
  sparingly.
- **Hyphens:** Hyphenate a compound modifier placed before a noun
  (*the upper-left corner*), not one after the noun. Add a hyphen when a prefix
  ends and a word begins with the same letter (*shell-like*).
- **End punctuation:** End sentences with a period. Avoid exclamation marks.
- **Semicolons:** Avoid semicolons to join sentences. Use them only in place of
  commas in a very complicated series.
- **Slashes:** Do not use slashes except in standard technical terms such as
  *TCP/IP* or *client/server*. Do not add spaces around a slash.
- **Quotes:** Use quotation marks only for a quotation from a source. Do not use
  them for code, user interface elements, or irony; mark those up with the
  format's own markup. Avoid single quotation marks. A period or comma goes
  inside the closing quotation mark. Use one quotation style consistently
  (straight or typographic), not a mix.

## Abbreviations, acronyms, and units

- Avoid abbreviations in general, and do not make plurals of them unless they are
  an acronym or initialism.
- **Introduce every acronym** with its expansion in parentheses at least once
  per major section. Use the acronym in a heading's title if that term is
  commonly known, then use the expansion the first time it appears in the text,
  then the acronym for the rest of the section.
- Form acronym plurals by adding a lowercase *s* or *es* with **no apostrophe**
  (*CDs*, *BIOSes*). Never use the possessive of an acronym (*the XML
  specification*, not *XML's specification*), and avoid possessives of
  trademarks and inanimate objects.
- Add a hyphen after a prefix only when it prevents ambiguity or misreading
  (*re-create* versus *recreate*).
- Do not use Latin abbreviations (*i.e.*, *e.g.*); write *that is* and *for
  example*. The one allowed exception is *etc.*

## Numbers and measurements

- Write the integers 0 through 9 as words; use numerals for all other numbers.
- When a measurement uses an abbreviated unit, always use a numeral and a
  non-breaking space between the number and the unit. Use the *%* sign with a
  number and no space.
- Use numerals in measurements even where the integer would otherwise be written
  out.

## Example names and placeholders

Use the standard SUSE placeholders so examples stay recognizable and reusable:

- **Domains:** `example.com` and `example.org`.
- **Hosts:** names from the solar system (`sun` for the primary system, then
  planets such as `earth` or `mars`).
- **IPv4:** addresses from the `192.168.255.x` range.
- **IPv6:** addresses from the `2001:0db8::/32` range.
- **Users:** open-source mascots (Tux, Wilber, Foxkeh, Konqi, Duke).
- **Files and paths:** use forward slashes under Linux, start an absolute path
  with a leading slash, add a trailing slash for a directory, and preserve case
  exactly. Use backward slashes only when describing a Windows file system.
  Capitalize a file extension in a compound word (*PDF file*).

## User interface wording

- Refer to a user interface item by its label, capitalized exactly as in the
  interface.
- Do not add trailing punctuation (*…* or *:*) to a label.
- Prefer *click OK* to *click the OK button*. Name the item type only when the
  dialog is complex and the type adds clarity.

## Trademarks

- Never use a trademark in a heading.
- Use the ®, ™, or ℠ symbol only for SUSE products.
- Mark a third-party trademark or service mark with an asterisk (*).
- Do not use a trademark as a verb or in the possessive.

## Inclusiveness and accessibility (language level)

- Do **not indicate gender**. Prefer the plural so *they* works; otherwise use
  *he or she*.
- Follow the **Inclusive Naming Initiative** and its word lists, and check SUSE's
  terminology database for inclusive recommendations.
- Describe images with **plain, descriptive alt text** that states the essential
  content and function, not *See screenshot*.
- When a table cell has no data, write *N/A* or *Not applicable* rather than
  leaving it empty.

## Global audience and translation

- Keep sentences to **25 words or fewer** so they translate cleanly.
- Use **consistent phrasing** for repeated tasks to maximize translation-memory
  reuse.
- Use **international examples**; avoid country-specific or culturally specific
  terms.
- Do **not split a single sentence** across a list. Finish the sentence first,
  then open the list (*To start the update, use the following commands:* then the
  list), not a sentence broken by list items.

## Review output format

Use the same severity scale as the format skills so that reports can be merged.
Report findings in the following order:

1. **Errors**: grammar, spelling, product-name or terminology conflicts, and
   statements that obscure meaning. These block publication.
2. **Warnings**: clarity, tone, consistency, or translation problems that
   should be fixed.
3. **Suggestions**: optional polish that is not a rule violation.
4. **For the format skill**: any structural or markup observation, such as
   section depth, list or table markup, figure alt-text placement, identifiers,
   includes, metadata, or build settings. Name the skill to route to:
   `suse-product-documentation` or `suse-best-practices-guide`. Do not fix markup
   here.

For each finding, give:

- **Location:** the section or line.
- **Issue:** the problem and the rule it violates.
- **Suggested fix:** a concrete, ready-to-use rewrite.

After the findings, summarize the text's overall readiness and note anything
that requires a terminology decision (for example, a newly introduced term or a
product-name spelling question) for the author to confirm.

When a suggested rewrite would change a heading, title, link text, or anything
used as an identifier target, say so explicitly and hand the markup update to the
format skill. Do not silently change text that other parts of the document
reference.

## Scope

This skill covers **language only**: word choice, grammar, sentence flow,
terminology, and tone. It does **not** enforce formatting or markup syntax such
as AsciiDoc or DocBook. For structural and formatting review, use
`suse-product-documentation` for DocBook books and articles or
`suse-best-practices-guide` for AsciiDoc Best Practices articles. When the two
overlap, this skill owns the language issue and the format skill owns the
formatting issue. For the authoritative rules, consult chapter 6 of
[documentation.suse.com/style](https://documentation.suse.com/style).

## Reference

For the authoritative and complete set of rules, consult
[documentation.suse.com/style](https://documentation.suse.com/style). For a
detailed, example-rich version of these language rules, load
`references/language-rules.md`.
