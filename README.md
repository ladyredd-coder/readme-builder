# README Builder

A reusable AI skill, Markdown reference kit, and PowerShell validator for drafting and verifying clean, accurate project `README.md` files without leftover placeholders or broken links.

## Features

- **Structured Skill Workflow (`SKILL.md`):** Guides AI coding assistants through gathering real project facts before writing documentation.
- **Reference Templates (`references/`):** Includes `readme-template.md` and `section-guide.md` for consistent section ordering, setup steps, and project structure trees.
- **Automated PowerShell Linter (`scripts/check-readme.ps1`):** Audits any Markdown README for required headings, empty sections, broken relative file links, invalid `#anchor` links, unclosed code fences, and leftover placeholders.
- **Portable Test Suite (`tests/run-tests.ps1`):** Verifies both passing and failing fixtures locally using `$PSScriptRoot` relative paths.

## Project Structure

```text
readme-builder/
|-- SKILL.md                       # AI skill instructions and workflow rules
|-- README.md                      # Repository documentation
|-- references/
|   |-- readme-template.md         # Standard project README skeleton
|   `-- section-guide.md           # Section-by-section writing rules
|-- scripts/
|   `-- check-readme.ps1           # PowerShell README validator
`-- tests/
    |-- README.md                  # Passing sample fixture
    |-- bad.md                     # Failing sample fixture
    |-- run-tests.ps1              # Automated test runner
    `-- img/
        `-- screenshot.png         # Fixture asset for relative link checks
```

## Setup

Clone the repository locally to run the validator or copy the skill into your local skills directory.

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ladyredd-coder/readme-builder.git
   cd readme-builder
   ```

2. **Install as a global skill (optional):**
   ```powershell
   Copy-Item -Path "." -Destination "$env:USERPROFILE\.claude\skills\readme-builder" -Recurse -Force
   ```

## Usage

Run `scripts/check-readme.ps1` against any project `README.md` from PowerShell:

1. **Validate with default required sections (`## Setup` and `## Features`):**
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\scripts\check-readme.ps1" -Path "C:\path\to\your-project\README.md"
   ```

2. **Validate with custom required headings:**
   ```powershell
   powershell -ExecutionPolicy Bypass -Command "& '.\scripts\check-readme.ps1' -Path 'C:\path\to\your-project\README.md' -RequireHeading @('Overview', 'Live site')"
   ```

3. **Run the built-in test suite:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\tests\run-tests.ps1"
   ```
