# Section Guide

What each section must contain, the rule it follows, and a weak/strong pair so the difference is visible.

---

## Title and description

**Rule:** One sentence. What it is, then who it is for. No slogan.

- Weak: `# My Project — Welcome! 🎉`
- Strong: `# My First Website — a three-page portfolio site built for DEV.140 at Campus.`

The description is the only part of the README most visitors read. Write it before anything else and rewrite it last.

---

## Status

**Rule:** Say whether it works, in the first three lines after the title. Pick one of: actively developed, complete, or early stage. Attach the live URL here if there is one.

- Weak: `This project is still being worked on.`
- Strong: `Actively developed. The three pages and contact form are working; the roadmap lists what is not built yet. **Live site:** https://ladyredd-coder.github.io/my-first-site/`

Never imply something is finished when it is not. A reviewer who finds a broken feature after reading "complete" distrusts everything else.

---

## Tech stack

**Rule:** A table of layer, technology, version. Versions come from the manifest, not memory. Two columns are enough for a small project.

Read `package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`, or `Cargo.toml` before filling this in. If a project has no dependencies, list the languages and the browser or runtime it targets instead of leaving the table blank.

---

## Setup

**Rule:** A numbered, copyable sequence that works on a clean machine. Every step ends with what the reader should see.

Structure it as **Prerequisites → Install → Run → Build** (drop Build if there is no build step).

- Prerequisites are the things that must already be installed, with versions. Do not list Git unless the project actually needs it.
- Install is the clone plus the package manager install, in one fenced block.
- Run is the exact dev command from the manifest, followed by a checkpoint.
- Build is the production command and where its output lands.

Checkpoints are mandatory:

- Weak: `Run npm install and then npm start.`
- Strong: a fenced block with `npm install` and `npm run dev`, then `You should see Local: http://localhost:3000.`

If the project needs environment variables, name every one in a table and point at the example file. Never write `add your API key here` without saying which variable it goes in.

---

## Usage

**Rule:** The shortest honest description of the first thing a user does, plus what they get back. For an app, walk one path. For a library, show one minimal call. For a static site, say how to open it.

- Weak: `This project can be used in many ways.`
- Strong: `Open index.html in a browser, or visit the live site. The menu button appears below 768px; the contact form on About validates before it submits.`

---

## Project structure

**Rule:** The real tree, two levels deep, every line annotated with what lives there. Skip this section for repos small enough to read in one screen.

An annotation is not a restatement of the folder name:

- Weak: `├── styles/          styles`
- Strong: `├── styles/style.css  palette variables, grid breakpoints, focus ring`

---

## Features

**Rule:** Each bullet is one capability and one file path. If you cannot point at code, delete the bullet.

Write them as facts, not promises: "validates required fields before submit (`scripts/script.js`)" rather than "awesome validation". Group into headings once there are more than about eight.

- Weak: `- Responsive design`
- Strong: `- Mobile-first grid with 2- and 3-column breakpoints at 600px and 900px (styles/style.css)`

---

## Decisions

**Rule:** Explain the choices a reader would otherwise question, and alternatives that were rejected. This section cannot be generated — it is the reason a README is worth reading rather than skimming.

- Weak: `- Used CSS grid.`
- Strong: `- **Grid over flexbox for the cards** — the layout needed consistent row heights across three breakpoints, which flexbox only gave with fixed heights.`

Include constraints: what the deadline, the browser support target, or the assignment rules forced.

---

## Accessibility

**Rule:** Name the tool, the result, and anything still outstanding. Include this section for anything with a user interface; delete it for libraries and CLIs.

- Weak: `- Made it accessible`
- Strong: `- WAVE reports 0 errors and 0 contrast errors on all three pages. Every text/background pair passes WCAG AA in the WebAIM Contrast Checker.`

If something is not accessible yet, say so plainly. An honest gap is worth more than a false pass.

---

## Roadmap

**Rule:** A checkbox list of what is not built, described concretely enough to be a task. Delete the section when nothing is planned.

- Weak: `- [ ] Improve things`
- Strong: `- [ ] Add a project filter that narrows the card grid by tag`

---

## License

**Rule:** Name the license, or say there is none. Check for a `LICENSE` file before writing anything. Do not invent MIT because it is the common default.

---

## Table of contents

**Rule:** Add one only past about eight sections. Link with anchors that match the headings exactly, and re-check them after any heading rename — a broken anchor is worse than no table.
