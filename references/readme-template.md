# README Template

Copy this skeleton and fill it in order. Delete any section that does not apply; never leave an empty heading behind. Every `<!-- replace: -->` note must be gone when you finish.

---

```markdown
# Project Name

One sentence: what this is and who it is for. No slogan, no "welcome to my project".

<!-- replace: the sentence above with a real description a non-technical reader understands -->

## Status

<!-- Keep ONE of these lines, delete the rest, then add specifics -->
Actively developed. The features listed below are working; the roadmap describes what is not built yet.

<!-- or -->
Complete. No further changes planned.

<!-- or -->
Early stage. Only the parts described under "Setup" exist so far.

**Live site:** https://example.com

<!-- Delete the live site line if there is no deployment. -->

## Tech stack

| Layer | Technology | Version |
|---|---|---|
| Language | | |
| Framework | | |
| Styling | | |
| Tooling | | |

<!-- Replace: pull real versions from the manifest. Delete rows that do not apply. -->

## Setup

### Prerequisites

- Node.js 20 or later (or the real requirement for this project)
- Git

<!-- Replace: list what must already be installed, with versions. -->

### Install

```bash
git clone https://github.com/owner/repo.git
cd repo
npm install
```

You should see `added N packages` with no errors.

### Run

```bash
npm run dev
```

You should see `Local: http://localhost:3000`.

### Build

```bash
npm run build
```

Output goes to `dist/`.

<!-- Delete the build section for projects with no build step. -->

## Usage

Two to five sentences or a short list showing the main thing a user does with this project, then what they see.

<!-- Replace with the real first-run path, not a generic description. -->

## Project structure

```
repo/
├── src/            what lives here
├── public/         what lives here
└── package.json    what it configures
```

<!-- Replace with the real tree, two levels deep. Annotate every line. -->

## Features

Each feature maps to a file or area of the code.

- **Feature name** — what it does, in one line. (`src/path/to/file`)
- **Feature name** — what it does, in one line. (`src/path/to/file`)

<!-- Replace every bullet with something you verified exists. Delete any bullet you could not verify. -->

## Decisions

<!-- Optional but valuable. Delete only if there is genuinely nothing to explain. -->

Short notes on choices a reader might otherwise question.

- **Choice** — why it was made, and what the alternative would have cost.
- **Constraint** — what limits the design and why.

## Accessibility

<!-- Include for anything with a user interface. Delete for libraries and CLIs. -->

- What was checked, with what tool, and the result.
- Anything intentionally not accessible yet, stated plainly.

## Roadmap

- [ ] Not built yet, described concretely
- [x] Built

<!-- Replace with real plans. Delete the section if nothing is planned. -->

## License

MIT. See `LICENSE`.

<!-- Replace with the real license, or "No license specified" if there is none. -->
```

## Notes on filling it in

- **Status before features.** A reader decides whether to keep reading based on whether the project works. Put that in the first three lines after the title.
- **Setup is the section people actually use.** Test it. If you cannot test it, say so in your reply to the user.
- **The structure tree earns its space** only when every line is annotated with what lives there.
- **Features are claims.** A reviewer who cannot find "dark mode" in the code stops trusting the rest of the README.
- **Decisions is the section that is unique to this project.** It cannot be generated from a template, which is exactly why it is worth writing.
