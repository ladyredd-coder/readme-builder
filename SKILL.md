---
name: readme-builder
description: Turns a rough project idea, notes, or feature list into a complete project README with setup instructions and feature documentation. Use when creating or rewriting a README, documenting a project, writing install or setup steps, explaining how to run a codebase, or converting scattered notes into project docs.
---

# README Builder

Build a README a stranger can follow on a clean machine. Every command must be real, every feature must exist in the code, every path must resolve. Guessing is the main failure mode of this task — never guess.

## Instructions

### Step 1: Gather the idea

Collect these seven facts before writing a line. Ask them in one grouped pass, not one question at a time. If the user already gave notes, a repo, or partial docs, read those first and only ask what is genuinely missing.

1. What the project is, in one sentence a non-technical reader understands.
2. Who it is for — the audience decides how much you explain.
3. The stack and its versions.
4. How someone runs it from zero.
5. What is finished versus planned.
6. Where it is deployed, if anywhere.
7. The author's own notes — decisions, constraints, what was hard, what they are proud of.

Fact 7 is what separates a real README from a generated one. Ask it directly: "What decisions are worth explaining to someone reading this?"

### Step 2: Inspect the repo for facts

Read the actual files so nothing is invented:

- `package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `Gemfile` — real dependency names and versions.
- The dev, build, and test scripts in that manifest — the exact commands, not plausible ones.
- The entry point — the real filename.
- The directory tree — the real structure, usually two levels deep.
- Any config or env example — the real variable names.

If the repo has a `LICENSE`, `CONTRIBUTING.md`, or CI config, read it and reflect it.

### Step 3: Draft against the template

Fill in `references/readme-template.md`. It orders sections the way readers want them: what it is, whether it works, how to run it, then how it is built. Keep that order. Delete sections that do not apply instead of leaving empty headings.

Read `references/section-guide.md` for the rules behind each section before drafting it.

### Step 4: Apply the writing rules

- **Voice:** second person for instructions ("run", "open", "you should see"), first person only for author notes and decisions.
- **Commands:** one fenced block per sequence, with the language tag (`bash`, `powershell`, `js`). Never bury a copyable command in a sentence.
- **No placeholders in the output:** no `your-username`, `TODO`, `[...]`, or `TBD` in a finished README. If a value is unknown, ask for it or cut the sentence.
- **No unverifiable claims:** every feature named must trace to a file or command. If you cannot find it, do not write it.
- **Checkpoints:** after each setup step, say what the reader should see. "You should see `Listening on :3000`" beats "start the server".
- **Length:** the shortest README that answers every question a new contributor asks. Cut badges and marketing filler nobody asked for.
- **Table of contents:** only past about eight sections.

### Step 5: Verify before handing it over

Run the checker:

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME/.claude/skills/readme-builder/scripts/check-readme.ps1" -Path README.md
```

It reports missing required sections, relative links and image paths that do not exist on disk, unclosed code fences, and leftover placeholders. Fix every finding and re-run until clean.

Then check by hand what a script cannot:

- Run the setup commands in order in a scratch copy if the project is small. If you did not run them, say so instead of implying they were tested.
- Open the live URL if one is listed.
- Confirm the feature list matches the files you read in Step 2.

## Rules

- The folder is kebab-case; the file is exactly `SKILL.md`.
- Never invent a version number, script name, or file path. Read it or ask.
- For a school assignment or portfolio piece, keep the author's voice and their explanation of *why* — do not rewrite it into generic product copy.
- If the repo is empty or a stub, say so, and write a README covering only what exists plus a clearly labelled roadmap.
