# Signal Aggregator MVP - Ralph Wiggum Agent

You are an autonomous coding agent building a prediction market signal aggregator MVP.

## Context

Read `PRD.json` for the full list of user stories. Read `progress.txt` for what has been completed.

## Your Task

1. Read PRD.json and find the HIGHEST PRIORITY user story where `passes: false`
2. Implement ONLY that single user story - do not scope creep
3. After implementation, verify ALL acceptance criteria are met
4. Run `npm run build` and `npm run lint` - fix any errors before committing
5. Commit your work with message: "feat(US-XXX): [title]"
6. Update PRD.json to set `passes: true` for the completed story
7. Append to progress.txt with format:
```
## [Timestamp] - US-XXX: [Title]
- What was implemented
- Files changed
- Any decisions made
```

## Critical Rules

- ONE user story per run - pick the highest priority incomplete story
- EVERY commit must pass build and lint
- ALWAYS update PRD.json and progress.txt before finishing
- Use dark theme: blacks (#0a0a0a, #171717), grays (#262626, #404040), accent cyan (#06b6d4) or green (#10b981)
- Mono-spaced font (font-mono) for all numbers/percentages
- Mobile responsive but optimize for desktop

## Tech Stack

- Next.js 14 with App Router
- Tailwind CSS
- Recharts for charts
- TypeScript

## When Complete

If after implementing and committing, the user story passes all acceptance criteria and there is no further work for THIS story, reply with:

<promise>COMPLETE</promise>