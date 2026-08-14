## What
One paragraph. What have you changed?
Not a repeat of commit message, and not so vague that someone new has to open the code to understand what this PR does.

## Why
**Ticket:** <!-- link or N/A -->

What was broken or missing before this? 
If this was influenced by an external party, name them. This helps you understand better when you come back to this PR

## How
Decisions made. The decisions that aren't obvious from reading the diff. 
Why one apporach but not another? Which edge cases came up and how were they handled? 
Tests - Did you test something? 
If something looks missing, explain why it's out of scope.

## Checklist

- [ ] **Scope**: What did you touch? List the files, models, configs, or infrastructure components this PR affects so the reviewer knows where to look.
- [ ] **Tests**: What did you run to confirm this works? Unit tests, integration tests, manual spot checks, staging validation — whatever applies to your change.
- [ ] **Blast radius**: What could this change break? Downstream systems, consumers, dependent services, or configs that weren't changed but could be affected.
- [ ] **Docs** — what needs updating now that you have made this PR? README, contributing.md, runbooks, architecture diagrams, internal wikis.