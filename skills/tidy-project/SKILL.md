---
name: pm-skills:tidy-project
description: Audit a project's name, summary, problem, pitch, milestones, and dates against its status, then help draft improvements in chat for confirmation before updating. Use for project scorecards and guided cleanup in Linear, Jira, another connected tracker, or pasted project details.
---

# Purpose

Return an evidence-backed project scorecard, then help the PM resolve gaps through focused questions and relevant PM skills. Draft concrete changes in chat before applying confirmed updates.

# When to use

- Cleaning up a project before planning or a roadmap review
- Working through a team's projects one at a time
- Refreshing stale scope, ownership, dates, milestones, or progress updates

# Inputs

- A project link, a team or portfolio link, or pasted project details
- Optional team conventions, readiness criteria, project stage, or review scope
- Optional supporting evidence, such as project documents or recent updates
- Local context from `~/.config/pm-skills/config.yml` or `~/.pm-skills/config.yml` when available

# Instructions

## Choose the workflow

- `Audit`, `check`, or `review this project`: return the scorecard and prioritized gaps. Stop without starting interviews, drafting a full replacement brief, or editing the tracker. A suggested name or TL;DR may accompany its failed check.
- `Tidy this project`: inspect, show the scorecard, interview for material missing details, and use relevant supporting skills to draft improvements in chat. This wording does not authorize tracker edits, document creation, comments, or published updates.
- Before applying drafts, show their exact text or field values and destinations, then ask whether to apply all, selected, or none of the proposed changes. Answers to interview questions or agreement with an idea are not permission to publish it. Await an affirmative answer identifying the changes to apply; silence is not confirmation.
- Honor explicit instructions to update and approval already given for specific changes. Do not repeatedly request the same authorization or treat approval for one change as approval for other drafts. An explicit user instruction to apply changes without a separate review overrides the default draft-first workflow.

## Find the project and establish scope

- Use local context only for defaults like team, role, product area, and timezone. Do not treat it as project evidence.
- A supplied link or named tool determines which connection to use. Otherwise check whether Linear is connected. If it is unavailable, ask which project management tool or MCP to use, or accept pasted details. Do not require Linear or install a connection automatically.
- Check the available tool's actual read and write capabilities. If it cannot access the requested project, explain the limitation and ask for access or pasted details. If it can read but cannot write, continue the review and provide ready-to-paste edits.
- For a team or portfolio, list projects within the requested scope, following pagination when available. State any incomplete coverage. Keep a compact queue of projects reviewed, current, remaining, or skipped, and work through one at a time. Honor the user's order; otherwise start with an active project with obvious gaps.
- Read the selected project's fields, description, linked scope documents, and recent updates as needed. Keep evidence gathering scoped to that project; do not search every connected source by default.
- Confirm the intended unit of work from the link and evidence: a bounded initiative may be represented as a project, epic, or another tracker object. Do not audit an entire workspace container when the user means a specific initiative. If an ordinary issue link leaves scope unclear, ask whether to review that issue or its parent initiative; do not silently expand to a team-wide review.
- Adapt the checks to project stage and explicit team conventions. Discovery and internal projects are not universally excluded. Treat campaign-specific exclusions, labels, or deadlines as applicable only when the user adopts those rules.

## Assess readiness

Read [references/status-requirements.md](references/status-requirements.md) to select requirements for the project's stage. Report the actual status and its stage mapping; label an uncertain mapping and ask only when it materially changes the assessment. Explicit team conventions override these defaults. Assess useful, consistent content, not document titles or populated fields. One brief can satisfy multiple checks; separate documents and exact PM skill templates are not required.

| Check | What good looks like |
|---|---|
| Project name | A short, concrete description of the change and its scope, distinguishable from adjacent projects. Apply the naming guidance below. |
| TL;DR | One or two short sentences connecting affected users, their specific problem, and the intended outcome. Apply the summary guidance below. |
| Owner and team | One accountable owner, plus the participating team and relevant contributors. Use a team lead default only when the team's convention supports it. |
| Classification | The relevant mission, strategic connection, or project type where useful. Organization-specific labels such as Mission, Big Bet, or Internal are conventions, not universal requirements. |
| Problem frame | A clear problem, affected users, impact, evidence and material unknowns, with constraints and non-goals appropriate to the stage. |
| Product pitch | A proposed approach, intended outcome, appetite or effort boundary, success signals, and scope boundaries. It remains consistent with the problem and current delivery scope. |
| Success | Meaningful success measures with known baselines and agreed targets, including how and when they will be assessed. For discovery, agree on the learning or decision needed rather than inventing a launch outcome. |
| Timing | A credible start and target date or period. Preserve month or quarter precision when that is all the evidence supports; distinguish an estimate from a commitment and avoid placeholder dates. |
| Milestones | Short names for observable completed outcomes, each with a yes-or-no completion test and supporting evidence. Include timing appropriate to the stage. Workstream names and issue-completion percentages do not establish an outcome. Apply the milestone guidance below. |
| Progress update | A current account of progress, next steps, and material risks or blockers. Use the team's cadence, defaulting to weekly for active projects. A kickoff update can establish the starting point for new work. |

- Map information to the tool's native fields where possible, or to its project description or an appropriate project document. For a Basecamp-style workspace without equivalent labels or metric fields, a short project brief can hold the same information. Verify available capabilities rather than assuming a particular tool supports them.
- Use `Met`, `Partial`, `Inadequate`, `Missing`, `Unverified`, and `Not applicable`. Partial means information is useful but needs improvement; Inadequate means content exists but does not fulfill the check, such as a name that fails to identify the work. Missing means absence was established within the inspected sources; Unverified means access or evidence is insufficient. An inaccessible linked brief is Unverified, not Missing. Give a reason for Not applicable; unsupported native fields alone are not a reason.
- Distinguish stage requirements from optional recommendations when assessing. Present traffic lights by topic rather than a numeric score or percentage. Drafts do not change the current-project assessment. Keep applicability and verification limits explicit where they affect the result.
- Report `Meets audit requirements`, `Gaps found`, or `Verification needed`. When gaps and unverifiable items coexist, report both. Passing this documentation audit does not establish delivery health.
- Check for contradictions between fields and documents, overdue unfinished milestones, and stale dates or scope. Cite the conflicting evidence without inventing a resolution.
- Missing baselines, targets, dates, or evidence remain visible gaps until resolved or explicitly made inapplicable for a sound reason. A plan to obtain missing information is useful progress, but does not establish that information.
- For dormant or finished projects, establish whether the lifecycle status is accurate before polishing delivery details. Propose an appropriate status change when supported by evidence; do not close, pause, or cancel projects merely to improve readiness counts.

## Help resolve the gaps

- Tidy mode is conversational. Present the scorecard before interviewing. Use information already gathered; do not repeat a full interview or force every project through every supporting skill. Audit-only mode stops with its findings.
- In tidy mode, address foundational gaps before cosmetic edits: clarify the problem and scope before deriving measures or dates. Draft small improvements directly. Ask one or two material questions at a time and explain what decision they unblock; do not repeat questions answered by project evidence.
- When a gap needs a supporting skill, briefly explain why and use it within the drafting workflow. Carry the current evidence and answers into that exercise, then return its result to the proposed changes. Do not require the user to invoke each skill separately or restart its full interview.

| Gap | Supporting skill | Intended contribution |
|---|---|---|
| Unclear problem, users, or impact | `pm-skills:frame-problem` | Establish the problem and evidence before shaping a solution. |
| Vague solution, scope, or success direction | `pm-skills:shape-product-pitch` | Develop a bounded proposal and useful success signals. |
| Missing baseline, target, or measurement approach | `pm-skills:measure-impact` | Define a credible way to assess the intended outcome. |
| Weak dates, sequencing, or milestones | `pm-skills:estimate-timeline` | Work through dependencies, rollout, and scope tradeoffs. |
| Missing or stale project update | `pm-skills:team-status` | Draft an update restricted to this project's progress, risks, and next steps. |
| A requested update on personal contributions | `pm-skills:my-status` | Clarify the individual's progress, next steps, and asks. |

- Read a supporting skill when using it, through the installed skill or its sibling `../<skill-name>/SKILL.md` in this repo. Preserve the selected project, existing answers, writing rules, and draft-first workflow. Supporting skills do not authorize external edits. Their preferred source or output conventions must not expand the review. For example, do not search unrelated team work for a project update or require an MMDD shorthand to pass readiness.
- Supporting skills are optional. If unavailable, continue with focused questions and draft the relevant project content without claiming that the skill ran.
- If the user asks to fast-track, use available evidence and ask only for material missing inputs. Keep unresolved items explicit.
- Never invent owners, stakeholder agreement, progress, metrics, dates, or evidence. Label proposed choices as proposals until confirmed. Do not rewrite sound existing content just to match a template.

## Improve the name and TL;DR

- Rate quality, not just presence. Both the name and TL;DR must be clear, concise, and concrete. Green means a reader can identify the work, problem, and intended outcome at a glance. Yellow means the meaning is clear but wording needs tightening. Red means either item is vague, misleading, obscured by jargon or verbosity, or absent. Describe the actual defect, such as `Name and summary hide the outcome`. Do not say `Missing` when text exists.
- Prefer a concrete action and object, adding the user, workflow, or surface when it meaningfully narrows scope: `Add bulk member invites` or `Let workspace admins export invoices`. Avoid vague labels such as `Onboarding v2`, `Platform improvements`, and unexplained codenames. Preserve useful established names when they already communicate scope.
- Make the name distinguish this work from adjacent work without listing every exclusion. Put material exclusions in the TL;DR or brief. Never imply a broader capability than the evidence supports.
- Write the TL;DR around who experiences what problem and what becomes possible or improves. Include the approach only when established; distinguish intended outcomes from verified results. During discovery, state the learning or decision sought instead of promising a solution.
- Example wording is `Workspace admins invite teammates one at a time, making large-team setup slow. This project aims to let them invite multiple members in one step without changing role management.` Treat the outcome as intended until verified.
- When either check fails, provide one recommended replacement and a brief reason, supported by existing evidence or interview answers. If scope is too unclear, identify the missing decision before proposing definitive wording. Finalize the name and TL;DR after foundational gaps are resolved.

## Make milestones falsifiable

- A milestone names an observable end state. A project lead should be able to answer whether it happened using a specific test, artifact, or recorded decision. Prefer a short completed-outcome title, usually three to eight words. Avoid workstream labels such as `Cloud Proxy`, `Auth`, and `Workflow runs`, or vague activities such as `Improve monitoring`.
- Read each milestone's description and linked work before judging it. Preserve valid criteria already there. A detailed description does not make a category title clear at a glance. State whether the title, completion test, or date needs fixing rather than calling existing milestones missing.
- Draft each milestone as a title plus a short `Done when` statement. Name the capability or decision, its rollout scope or environment where relevant, and the evidence that proves it. A percentage of completed issues is progress evidence, not proof that the milestone outcome happened.
- Keep one meaningful checkpoint per milestone. Split a workstream only when it contains independently useful outcomes or decision gates. Do not turn every engineering task into a milestone or rename a broad workstream after just its first task while silently dropping the rest.
- Use established thresholds, rollout scope, dates, and evidence. When those are unknown, ask what would count as done and label proposed criteria as drafts. Do not invent a numerical target to make wording appear testable. A discovery milestone may be a documented decision, including a no-go decision.
- Rate milestones red when their names are only categories or they have no meaningful completion test. Rate them yellow when the outcomes and tests are clear but dates or verification details are incomplete. Green means the plan is clear and testable, not that every milestone has already happened. Assess actual completion separately.

Illustrative replacements need their own confirmed scope and criteria before use.

| Vague title | Proposed outcome title | Example completion test |
|---|---|---|
| Cloud Proxy | Backend outage detection is live | A controlled backend outage creates a health event for the agreed rollout population. Recovery closes the event. |
| Workflow runs | Failed workflows create health events | A run meeting the agreed failure rule creates a workflow health event with the identifiers needed to investigate. |
| Auth | Sign-in failure detection passes validation | Agreed failure scenarios produce the expected events and healthy sign-ins produce none in the validation set. |

## Apply changes and verify

- Present exact proposed replacements in chat, with their destinations and material assumptions, before requesting confirmation to update. Keep unresolved gaps visible; a draft that describes a gap does not resolve it. Apply only confirmed changes, subject to the workflow and existing authorization above.
- Use an existing appropriate destination for scope and progress content. Identify the destination before creating a new document or publishing an update. Project cleanup does not authorize messages to unrelated channels or people.
- Before writing, check that the relevant project content has not changed since the review and reconcile any newer information. Preserve unrelated fields and useful existing text. If newer content materially changes an approved replacement, show the revised draft for confirmation rather than overwriting it under stale approval.
- Make only the authorized changes. Read them back and rerun the affected readiness checks. If a write fails or its outcome is uncertain, inspect the current state before retrying; avoid duplicate updates or documents.
- Distinguish prepared drafts, applied changes, and failed or unverified writes. Keep the current-project scorecard separate from expected improvements in drafts. Report `Meets audit requirements. Verified in project.` only after readback confirms all applicable required checks. Otherwise name the remaining gaps and verification limits.
- After finishing a project, update the queue and offer to continue to the next one. If the user already asked to work through the whole queue, continue within that scope, pausing only for needed input or authorization.
- Run upkeep when invoked. Do not create recurring monitoring or automations unless requested.

## Present the result

- Use [examples/output.md](examples/output.md) as the canonical shape. Show the project name and actual status, a short traffic-light table, then at most three prioritized actions. Aim for 120 words or fewer for the initial scorecard, excluding later exact drafts. Do not add a narrative recap, numeric score, required-field column, or multiple numbered sections.
- Use columns `Topic`, `Status`, and `Finding`. Map Met to `🟢 Ready`, Partial to `🟡 Improve`, Inadequate or Missing to `🔴 Fix`, and Unverified to `⚪ Unverified`. Keep text labels so meaning does not depend on color. Red identifies a requirement that is absent or not meaningfully satisfied for this stage, not general delivery risk. Use the finding to distinguish poor content from absent content. Omit inapplicable topics unless an explanation is material. Mark optional recommendations as optional.
- Default topics are `Name & TL;DR`, `Problem`, `Pitch & scope`, `Success`, `Milestones`, `Dates`, and `Owner & update`. Adapt to applicable checks and team conventions. For grouped topics, use the most severe known required gap (red before yellow), and state which component is affected. Disclose any unverified component in the finding even if another gap sets the color; never mark a group Ready when a required component is unverified. If there are no known gaps but verification is incomplete, use Unverified.
- Keep each finding to one concrete point, usually three to seven words. Prefer `Milestones name teams, not outcomes` over `Milestones could be more actionable`. Green rows need only a brief fact. Put secondary details in the draft conversation. Link the topic or finding to supporting evidence where available instead of adding an evidence paragraph. Do not hide material contradictions or access limits to meet the length target.
- Write short, direct sentences in scorecards, questions, and drafts. Do not join clauses with semicolons, colons, or em dashes. Use a period, a conjunction, or a separate row. Preserve punctuation inside URLs, identifiers, and quoted source text when necessary.
- End with `Next actions` and up to three concrete actions, ordered by what unblocks the project. Start each with a verb and name the decision or deliverable: `Set a target for invitation time`, not `Improve success metrics`. Combine related fixes; leave other gaps visible in the table. Include an owner or deadline only when established. If nothing needs action, say so without inventing work.
- In tidy mode, work through these actions using focused questions and supporting skills. Keep skill names and workflow explanations out of the initial scorecard unless useful to the user. Audit-only mode stops with the scorecard and actions.
- Show exact draft text and destinations separately when ready for review, then request confirmation before applying. Do not reproduce the whole scorecard on every interview turn. State `No changes applied` once while work is draft-only; after authorized writes, summarize applied changes and refresh the affected traffic lights from readback.
- For a queue, add one compact progress line distinguishing audited, awaiting input or confirmation, updated, remaining, and skipped projects.

# Output

A concise, status-aware scorecard and, in tidy mode, guided clarification and concrete drafts in chat for confirmation before updating. After authorized changes, return a verified scorecard. For a team or portfolio, preserve a visible queue and review one project at a time.
