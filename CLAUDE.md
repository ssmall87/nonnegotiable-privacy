# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A three-page static site that supports the iOS app **Non-Negotiable** (a 100-day habit-tracking app). It is intended to be served as flat files — likely via GitHub Pages. There is no build step, no package manager, no test suite, no JavaScript, and no backend.

The pages and their roles:

- `index.html` — Privacy Policy. Acts as the site root because GitHub Pages serves `index.html` by default.
- `marketing.html` — Marketing landing page describing app features.
- `support.html` — Support page with a contact-email CTA.

## Local preview

There is no build tooling. To preview, serve the directory with any static file server, e.g.:

```sh
python3 -m http.server 8000
```

Then open `http://localhost:8000/marketing.html` (or `index.html`, `support.html`).

## Architecture notes

### Each page is self-contained
Every HTML file embeds its full CSS inside a `<style>` block in `<head>`. There are no shared stylesheets, no shared partials, no asset directory. Edits to one page do not propagate. When changing visual styles you usually need to edit **all three files**.

### Shared design tokens (duplicated per file)
All three pages declare the same CSS custom properties at the top of their `<style>` block:

```css
:root { --bg: #1A1A1E; --fg: #F5F1E9; --muted: #8a8a92; --gold: #C9A961; }
```

Plus a shared typographic system: Didot (serif) for the logo and headings, the Apple system font stack for body text, gold as the single accent color, a 50px horizontal "bar" divider under the logo, and a 640px max-width centered column. Keep these consistent across pages when making changes — the visual language is meant to read as one site.

### Cross-page navigation
Pages link to each other by bare relative filename (`href="index.html"`, `href="support.html"`, `href="marketing.html"`). If you rename a file, update every reference. The contact link is consistently `mailto:nonnegotiable100@gmail.com`.

### Privacy claims are load-bearing
`index.html` is not just marketing copy — it's the privacy policy submitted to the App Store. Specific claims must remain accurate to the app's actual behavior:

- All data is stored locally in iOS UserDefaults; no backend, no transmission.
- No analytics SDKs, no advertising SDKs, no tracking.
- Sign in with Apple is the only auth; the app never sees a real email if the user hides it.
- The "Delete Account" flow inside the app must continue to wipe all local data.

Do not edit these claims to be more aggressive (e.g. removing caveats) without confirming the app still matches. Update the "Last updated" date when the policy's substance changes.

## Conventions

- HTML uses `<!DOCTYPE html>`, `lang="en"`, UTF-8, and the standard responsive viewport meta. Preserve these.
- No external JS or CSS dependencies — keep it that way unless explicitly asked.
- Indentation is 2 spaces.
- Do not introduce a build pipeline, framework, or asset bundler for changes that can be expressed as plain HTML/CSS edits.

## Branch

Development for documentation changes happens on `claude/add-claude-documentation-oxJ8C` per the task instructions.
