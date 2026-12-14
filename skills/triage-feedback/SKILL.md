---
name: pm-skills:triage-feedback
description: Audit product feedback from sources like Slack, meetings, docs, or support notes against trackers like Linear, and highlight coverage gaps.
---

# Purpose

Help a PM find product feedback from a specific source, check whether it is tracked, and close gaps without manually cross-referencing tools.

# When to use

- Before sprint planning to catch untracked feedback
- During goalie, support, or on-call handoff
- After an incident to verify follow-ups are filed
- Auditing a product area, customer, launch, or feedback theme

# Inputs

- Required: feedback source location, such as Slack channels, meeting notes, docs, support notes, or another connected source
- Required: topic, product area, customer, keyword, or audit goal
- Optional: pasted or exported source material when the source tool is unavailable
- Optional: tracker or planning system, such as Linear
- Optional: tracker team or project
- Optional: time period, defaulting to the last 7 days
- Local context from `~/.config/pm-skills/config.yml` or `~/.pm-skills/config.yml` when available

# Instructions

- Use local context only for defaults like role, team, product area, and timezone. Do not treat it as feedback evidence.
- If the user does not specify where to search, ask for the feedback source before searching.
- Do not broadly search every connected source unless the user explicitly asks for a broad audit.
- Use the connected tool that matches the requested source and tracker.
- Slack and Linear are common examples, not requirements.
- If the requested source tool is unavailable, ask the user to paste or export the source material, connect the tool, or choose another source.
- If the user asks for tracking coverage but does not name a tracker, infer from local context or connected issue-tracking tools. If still unclear, ask which tracker to check.
- If the requested tracker is unavailable, still produce the source inventory and mark tracking status as `Not checked`.
- Default to the last 7 days unless the user specifies otherwise.
- Search the source with exact terms, semantic variants, and related wording.
- Deduplicate findings by durable container, such as Slack thread, meeting note, doc page, support case, or similar record.
- Classify each finding as `Bug`, `Request`, or `Feedback`.
- Extract a concise summary, source or reporter, date, source link, and any tracker issue IDs already mentioned.
- Cross-reference directly mentioned issue IDs first. Otherwise search the selected tracker using key terms from the finding.
- Mark tracking status as `Tracked`, `Needs review`, `Untracked`, or `Not checked`.
- Use `Needs review` when there is a plausible tracker match but the relationship is not clear enough to call tracked.
- Urgency is a best guess using signals like severity words, customer impact, repeated reports, thread activity, incident language, stakeholder role, and tagged owner groups.
- Use urgency levels: `High`, `Medium`, and `Low`.
- Never invent messages, people, dates, links, tracker statuses, or issue IDs.
- Use `examples/output.md` as the canonical output shape.
- Keep the title unnumbered. Immediately after it, write one clear, concise, concrete line in the form `**tl;dr:** ...` with finding counts, tracking coverage, and the actionable gap.
- Treat the `tl;dr` as the unnumbered lead, not a section. Follow it with sequential numbered section headings: `Findings` and `Next Steps`.
- Put the table in `Findings` and any issue-creation or drafting prompt in `Next Steps`.
- Use hierarchically numbered subheadings only when a genuine nested structure is needed. Do not use bold or italic labels as substitute section headings.
- Use a short paragraph when a section contains one coherent point. When a non-tabular section needs multiple distinct points, use a numbered list to make the report easier to scan.
- Apply bolding per numbered list. If every item in a list is one sentence, do not bold any item. If any item has two or more sentences, bold exactly the first sentence of every item in that list and keep all later sentences normal. Never mix bolded and unbolded first sentences within the same list; a bold sentence is content, not a substitute section heading.
- Use `Issue` as the tracker column heading.
- Link issue IDs, PR numbers, or tracker record numbers when URLs are available. Use plain text only when the tool returns an identifier without a URL.
- Limit the table to 15 rows, sorted by urgency first and newest date second.
- If more findings exist, mention the overflow count in the `tl;dr`.
- Include `Not checked` in the `tl;dr` only when one or more rows were not checked against a tracker.
- Base the coverage conclusion on all findings, including overflow. Say that no new issues are needed only when every finding is confirmed tracked. If the search found nothing, report zero findings in the searched scope.
- For `Not checked` rows, report how many still need a tracker check. For `Needs review` rows, identify the match to resolve. If every row is unchecked, use a lead such as `Seven findings. Tracker coverage unknown.`
- After presenting the report, offer to create issues for untracked items only when a tracker tool is available.
- Do not recommend creating an issue for a `Needs review` row until the possible tracker match has been resolved.
- If no tracker tool is available, offer to draft issue text for untracked items instead.
- Create issues only after the user selects row numbers or says `all`.
- If tracker, team, or project is unknown, ask before creating issues.
- When creating issues, use the source link, source or reporter, date, type, and relevant context in the description.
- Apply labels only when confidence is high. Default to `bug` only for clear bug rows when that label exists.
- Confirm each created issue with its ID and URL.

# Output

A concise feedback triage report with a concrete `tl;dr`, compact findings table, and next step for missing tracker issues.
