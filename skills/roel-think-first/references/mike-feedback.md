# Mike's feedback log

What Mike said about Roel's work, newest first. The `roel-mike-reviewer` agent reads it before each review. Add an entry after each round of feedback from Mike: the date, the project, and his points in his own words. When a point keeps coming back, turn it into a rule in the agent's "Mike's rules".

## 2026-10-09 · Head Tags Analyzer and CodeBuddy (call with Mike and Frank)

Head Tags Analyzer (new web app compared with the old Chrome extension):

- Too much text; it reads as unedited AI output. "No fix now findings" and "5 findings should be fixed" are confusing and off-putting. The copy needs a full human rewrite.
- The old extension was easier to read: grouped by type (stylesheets, external JS, third-party) with icons and colors, a fast filter ("show only external JS"), and a monospace font for code.
- Neutral, friendly framing: blue is info, yellow is warning, red is critical.
- Syntax highlighting in code blocks. Show the full code behind an expand control, not cut at 64 lines.
- "Your code now" → "Current version" or "Current tag". "Data blocks" → "Info tags" or "SEO blocks". The excluded-scripts section → "Friendly scripts" or "Must-have scripts".
- Icons for each script type and tag category.
- Long explanations go into tooltips, not inline.
- Show bytes saved and render-time impact per fix, and order "How to fix" by priority and impact.
- Excluded scripts (SpeedCurve, New Relic): acknowledge the user's choice, "I know this is a performance issue, I'm keeping it".
- The Organize button (auto-reorder tags) was a key feature of the old version.

CodeBuddy plugin:

- Same AI-copy problem; full rewrite before the wordpress.org submission.
- Tone: calm, informative, not overwhelming, "like a buddy".

## Earlier feedback (no date)

- "I think conditionally loaded description is wrong, the AJAX, REST API, logged in users and user roles is for the Red circle."
- "We used to have the little icons that showed what backend meant, right now in the screenshot it's just text. There should be a visual indicator as well."
- "I preferred the bigger full circles of red and purple from the old version in the left side filtering. And the info popups for explaining what it is doing that were so good."
- "Styles instead of Files, Scripts instead of Files."
