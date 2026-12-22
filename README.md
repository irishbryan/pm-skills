# pm-skills

> **tl;dr:** PM skills turn messy product context into clear decisions, issues, plans, and updates. Engineers have found them useful because they reduce back-and-forth and make product work easier to act on.

## Skills

| Skill | Helps with |
|---|---|
| `frame-problem` | Getting from a vague request to a clear problem, business value, and next step. Inspired by [Framing](https://www.ryansinger.co/framing/) |
| `shape-product-pitch` | Turning a framed problem and direction into a concise product pitch. Inspired by [Shape Up](https://basecamp.com/shapeup) |
| `measure-impact` | Defining impact hypotheses, measures, and instrumentation |
| `create-okr` | Creating, sharpening, grading, and target-setting concise OKRs. Inspired by [What Matters](https://www.whatmatters.com/) |
| `create-strategy-canvas` | Creating an evidence-backed strategy canvas with cited competitor dossiers, crisp visual value curves when supported, plotted ASCII fallback when not, and ERRC moves. Inspired by [Strategy Canvas](https://www.blueoceanstrategy.com/tools/strategy-canvas/) |
| `create-issue` | Writing tracker-ready issues with context, done criteria, and scope |
| `estimate-timeline` | Creating launch estimates with milestones, risks, and scope tradeoffs |
| `tidy-project` | Auditing project content and recent status updates, then drafting improvements for confirmation before updating |
| `make-decision` | Turning fuzzy tradeoffs into decision memos with recommendations |
| `status-update` | Drafting a personal, team, or project update from context links, pasted notes, or recent work |
| `meeting-digest` | Pulling decisions, context, and action items out of meeting notes |
| `slack-recap` | Prioritizing missed Slack context into urgent items, actions, reviews, and FYIs |
| `triage-feedback` | Auditing feedback against tracked work and finding coverage gaps |

## Install

```bash
git clone https://github.com/irishbryan/pm-claude-skills.git pm-skills
cd pm-skills
./script/setup
```

One run installs the skills for Claude Code, Codex, and Amp on this machine. Keep the checkout in place: setup links the skills’ examples and references back to it.

## Use

| Agent | Command or prompt |
|---|---|
| Claude Code | `/pm-skills:frame-problem` |
| Codex | `$pm-skills:frame-problem` |
| Amp | `Use pm-skills-frame-problem to frame this request.` |

For example, use `$pm-skills:status-update Draft this week’s project update from these links` and include the relevant project, issues, or notes. Use “my update” for a personal update or name a team for a team rollup. Each uses the same progress, next steps, and risks/asks format.

## Notes

`script/setup` installs the skills and writes optional local context to `~/.config/pm-skills/config.yml`.

Local context gives defaults like name, team, role, product area, and timezone. It is not task evidence.

Some skills can use Slack, Linear, Granola, or Notion when connected. If tools are unavailable, paste notes, exports, or summaries instead. Creating or updating records requires explicit approval.

## Update

```bash
git pull
./script/setup
```

Amp requires hyphens instead of colons in skill names. Setup refreshes `pm-skills-<skill>/SKILL.md` in [Amp’s user skills directory](https://ampcode.com/docs/customize/skills#skill-sources-and-precedence), `~/.config/agents/skills/`, falling back to `~/.agents/skills/` if it can’t create that directory. It skips conflicting installs and leaves the Claude Code and Codex command names unchanged.

Run `amp skills list` to check for `pm-skills-status-update`. Amp may also report invalid names for the `pm-skills:` links it finds while scanning Claude Code and Codex skills. Those warnings don’t prevent the hyphenated skills from loading. In an open Amp thread, ask “Reload my skills” to pick up changes.

## Uninstall

```bash
./script/uninstall
```

This removes the skills managed by this checkout for all three agents and asks whether to keep your local context.
