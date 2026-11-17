---
name: roel-think-first
description: Turns a requirement from Mike, Matt or a client into decided requirements before any code, and runs a detail pass before handing work over. Use when starting a feature, report, export, script or UI from a request, when a change goes straight to production, or before presenting UI or results for approval.
---

# Think first

Roel is hired to solve a problem, not to type code. Once the problem is solved on paper, the code is the easy part. This skill makes the decisions the requester did not spell out, before they have to ask for changes, and checks the result through the requester's eyes before it is shown.

## Steps

### 1. State the problem

Write one or two sentences: who asked (Mike, Matt, a client), what outcome they want, and what they will **do** with the result. "A list of pages without a CTA" becomes "Matt wants to find the pages losing conversions so his team can add CTAs to them".

### 2. Interrogate the request

List the decisions the request leaves open. Cover each area that applies:

- **Scope**: which records (published only? drafts, private, trashed? which post types? which date range?).
- **Next action**: what makes acting on each row one click (a link to the editor, a link to the live page, the owner, the last-modified date)?
- **Shape**: columns and their order, sorting, grouping, totals, file format, where it lives (a Google Sheet, an admin page, a CSV, Slack).
- **Audience**: who can see or run it (administrators only? the whole team? visitors?).
- **Where it runs**: which pages, screens or requests; local, staging or production; once or on a schedule.
- **Edges**: empty result, thousands of rows, malformed data, slow external services.
- **Speed**: what it costs on each request, and whether it can run only where needed.

Example: "a Google Sheet with every page that has no CTA" → published pages only; columns for title, live URL, edit URL, word count, last modified; sorted by traffic when available; one row per page; a note saying how "CTA" was detected.

### 3. Decide

For each open decision, pick the answer the requester most likely wants and say why in a few words. Ask Roel (with `AskUserQuestion`, recommendation first) only about decisions that are genuinely ambiguous and expensive to undo. Show the decision list to Roel before writing code.

The step is done when every area in step 2 has an answer or is marked "does not apply".

### 4. Build

Build it following `roel-code-style`.

### 5. Detail pass

Before showing the result, look at it as the requester would. Ask "Would Mike like this?" and "What would Matt do with this on screen?", then check:

- **It answers the problem from step 1**, not only the literal request.
- **Data**: counts are right, links open the right place, the empty state says something useful, nothing is cut off.
- **UI that does not look AI-made**: platform styles first (WordPress admin classes in wp-admin); no gradients, emoji, decorative icons or generic card grids; each fact said once; the main object (the page, the tag, the URL) prominent and secondary data quieter; numbers read like a sentence ("14 pages without a CTA"); a color, pill or icon only for a real state; items in a row share size and vertical center; equal gaps between siblings; copy is plain and short.
- **Consistency**: a fix to one row, card or message is applied to every one of its kind.
- **Can something go away?** Remove sections that add nothing.

The pass is done when every check above holds or Roel has been told which one does not and why.

When the result is UI, UX or copy that Mike will see, have the `roel-mike-reviewer` agent look at it last (pass the URL or screenshots and the previous version, if any), then fix its findings. When Roel shares new feedback from Mike, add it to `references/mike-feedback.md`.

## Straight to production (cowboy coding)

Changes often ship straight to production: release, watch how it behaves, and fix any error right away. Ship it ungated unless Roel asks for a feature flag. Make that loop fast and safe:

- **Easy to undo**: the change lands as its own commit, so a revert restores the old behaviour with no data lost.
- **Data stays safe**: no destructive migration or bulk write without a backup and Roel's explicit go-ahead. Confirm the environment before running SQL (see `roel-code-style` → security).
- **Fail quietly**: an error in the new code falls back to the old output instead of breaking the page, and gets logged.
- **Cheap**: it costs nothing on requests that don't use it.
