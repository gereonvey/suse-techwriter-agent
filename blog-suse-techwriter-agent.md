# Building a Technical Writer Agent

I work in engineering, not in the documentation team, which is exactly why this problem interested me.
The SUSE documentation team reviews a lot of text.
Every book, guide, and Best Practices article has to match the [SUSE Documentation Style Guide](https://documentation.suse.com/style),
follow the structure the toolchain expects, and still build with DAPS, the DocBook Authoring and Publishing Suite.
Reviewers repeat the same checks on every change,
and their feedback often arrives after the author has moved on.

Engineers supply much of that text as subject matter experts,
and the documentation team depends on them for the facts.
Engineers can review their own content first,
so the documentation team receives a draft that already matches the format and the language rules.
The same rules make a new guide easier to start.
The agent loads the matching skill before drafting,
so the structure is right from the beginning instead of after a rewrite.

I built the SUSE TechWriter agent to learn how agents and skills work, that was the primary goal. 
The tooling is merely a secondary outcome:
One OpenCode agent with four skills. 
The agent reviews, drafts, and validates SUSE documentation,
which is meant to help engineers getting started with documentation and to take some of the review load off the documentation team.

## The review load

Documentation work has three layers: the structure the format expects,
the language the style guide requires, and the build itself.
Each layer is mechanical enough to automate.

I tried the obvious shortcut first: one long prompt that listed the rules.
It drifted.
It mixed AsciiDoc guidance into DocBook reviews,
and missed rules buried halfway down the prompt.
Following the motto *divide and conquer*, I started with a skill for language only,
added AsciiDoc for Best Practices Guides, then DAPS tooling, and finally the DocBook specifics.

## One agent, four skills

OpenCode is the AI coding agent I have been using for this, but it surely can be done with others, like Claude Code, as well.
An OpenCode agent is a role: instructions, a model, and tool permissions.
A skill is a focused rule set that the agent loads when a task needs it.
Both are Markdown files,
so both go through the same review as any other document.
A skill also works on its own, when you know which check you need.

| Component | Owns |
| --- | --- |
| `suse-techwriter` | Routing, drafting, review, validation, reporting |
| `suse-product-documentation` | DocBook layout, naming, structure, XML |
| `suse-best-practices-guide` | AsciiDoc Best Practices layout and markup |
| `suse-documentation-style` | Language, grammar, tone, terminology |
| `suse-daps` | Validation and builds, host or container |

The split follows the questions reviewers ask.
Is the document built the right way?
Does it read well?
Does it build at all?
A language pass that also edits markup moves identifiers.
A structural pass that also rewrites prose hides technical changes inside formatting fixes.

## How the agent works

The agent starts with the format, which the project decides.
It finds a `DC-*` file with `xml/` sources or a `DC-SBP-*` file with `adoc/` sources,
and asks when the format is ambiguous.
It loads the matching skills and the references the task needs, not the whole rule set.

Most of the work happens when it drafts, restructures, or reviews.

Finally, it validates the document and reports its findings.
It runs `daps -d <DC file> validate` and the project build,
then reports what the toolchain produced.
The report uses one severity scale:
**Errors**, **Warnings**, **Suggestions**, and **For suse-documentation-style**.
Each finding names a file, a location, the rule, and a fix.
The report closes with a verdict on whether the document is ready to build.
If the document needs rework, you can instruct the agent to do so.

## Guardrails

A few guardrails keep it from going rogue:

- **No invented facts.** The agent does not fill a gap with a plausible product name,
  version, menu path, or date.
  It asks, or marks the gap with `<remark role="needinfo">` in DocBook
  and a `//` comment in AsciiDoc.
- **No silent changes to technical meaning.** A doubtful claim is flagged,
  not quietly rewritten.
- **No unapproved commands.** Only `daps`, `xmllint`, and read-only `git` are pre-approved.
  The commands `git push` and `git reset --hard` are denied.
  Everything else asks first.

## Trying it

You need OpenCode V2 and a configured model.
DAPS is optional,
because the `suse-daps` skill can run the SUSE toolchain container instead, using `docker`.

```sh
./install.sh --dry-run
./install.sh
opencode reload
```

For installer options and the full skill list, see the [README in my repository](https://github.com/gereonvey/suse-techwriter-agent/blob/main/README.md).

The fastest way to see the point is to ask for something absurd:

```text
Create a SUSE Best Practices Guide on brewing coffee in an enterprise environment.
```

The result should be a formally correct Best Practices Guide about nonsense.
The format holds even when the content is silly.

For a real document, a review-only request looks like this:

```text
Use the suse-techwriter agent to audit this DocBook book.
Report only, do not edit. Put the validation result first.
```

If you want to start from a repository containing product sources,
a prompt like this gives you a starting point for manual or AI-assisted editing:

```text
Create SUSE Product Documentation for my-tool, based on the github.com/SUSE/my-tool.
```

A new Best Practices Guide is the smallest useful test.
The more information you give upfront, the better the result:

```text
Create a skeleton of a SUSE Best Practices Guide, with the title "This is my title".
```

None of this requires you to learn AsciiDoc, DocBook, or the specifics of the DAPS toolchain.
You bring the content.
The skills carry the format and the language rules, and the agent runs the build before you hand anything over.

## What I learned

This was primarily a learning exercise for me, and it was interesting to learn while creating something useful. 
Skills allow you to capture knowledge needed for certain tasks, like a recipe. It is reusable collection of instructions, rules, or tools for a specific subtask. It does nothing on its own.
An agent is a subsystem with its own goal. 
It thinks ahead, independently plans intermediate steps, and decides which skills to use and in what order to achieve the goal. 
To keep the analogy: Much like a chef.

The result of my learning excercise is far from perfect. 
The agent and its skills will need a lot more testing and tuning.
Neither the agent nor its skills replace a human sign-off, a real DAPS build, or the style guide. 
The point was never to remove the reviewer or editor, 
but to relieve them from the routine work and give them time to concentrate on what matters.
