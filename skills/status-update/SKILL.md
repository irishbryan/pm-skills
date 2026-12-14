---
name: pm-skills:status-update
description: Draft a personal, team, or project status update from context links, pasted notes, or recent work. Use for weekly updates, 1:1 prep, sprint reviews, and leadership rollups.
---

# Choose the scope

Use the requested person, team, project, audience, and reporting period. Default to the last seven days. “My update” calls for personal contributions. A project link on its own calls for an update on that project. Use the user's words to decide how several links fit together. Ask one focused question if different interpretations would materially change the update.

# Gather the evidence

- Start with supplied links and pasted material. Open each relevant link with its matching reader and stay within the requested scope. If a link is inaccessible, name the gap outside the draft. Use the remaining evidence or ask for an excerpt if the gap prevents a useful update.
- For requests without supplied material, use relevant connected sources such as Linear, Granola, or Notion. If none are available, ask for notes. Optional local context from `~/.config/pm-skills/config.yml` or `~/.pm-skills/config.yml` can supply defaults such as team or timezone. Base claims about work on the sources.
- For a personal update, look for work the person owned, initiated, coordinated, or followed through on. Attribute their contribution accurately. For a team or project, read relevant project and initiative updates and check issues and milestones for more recent progress. Describe shared outcomes and direct asks to the responsible function without naming individuals.
- Count a development once even if several sources mention it. Distinguish shipped work, work in progress, and planned milestones. Surface unresolved conflicts or missing evidence without guessing dates, metrics, or owners. Draft the update in chat.

# Write the update

Use the same format for every scope and input source. See the [team example](examples/output.md) or [personal example](examples/personal.md).

1. Start with an unnumbered title naming the scope and period. Follow it with a single `**tl;dr:**` line giving the most important outcome, next priority, and material risk or ask when present.
2. Use the unnumbered headings `PROGRESS`, `WHAT'S NEXT`, and `RISKS/ASKS`, in that order. Put shipped and in-flight work under progress and upcoming actions, milestones, and dates under what's next. Start each risk or ask with `RISK:` or `ASK:`. When an ask addresses a risk, use one `ASK:` item that gives the action and what depends on it. Keep independent risks separate.
3. Restart the numbered list at 1 in each section. If every item in a list is one sentence, leave them unbolded. If any item needs more than one sentence, bold the first sentence of every item in that list. Use `None this period` for a known empty section. Say when the sources leave a section unknown.
4. Link project names where useful, use readable dates, and omit issue IDs from the prose. Keep personal updates within 250 words and team or project updates within 300 words.
