# Widget Tracker

A small app that tracks widgets across three shelves, built for the DEV.140 final project.

## Status

Actively developed. The shelf list works; filtering is on the roadmap.

**Live site:** https://example.org/widgets

## Tech stack

| Layer | Technology | Version |
|---|---|---|
| Language | JavaScript | ES2022 |
| Build | Vite | 5.0 |

## Setup

Install dependencies and start the local server.

### Install

```bash
npm install
```

You should see `added 42 packages`.

## Usage

Open the app, pick a shelf, and the widget list filters to it.

## Project structure

```
repo/
├── src/       app source
└── img/       screenshots
```

![Screenshot of the shelf list](img/screenshot.png)

## Features

- Shelf switching with keyboard support (`src/shelves.js`)
- Live widget count per shelf (`src/count.js`)

## Roadmap

- [ ] Add tag filtering

## Contents

- [Setup](#setup)
- [Features](#features)

