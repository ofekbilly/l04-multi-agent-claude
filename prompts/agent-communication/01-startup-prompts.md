# 01 - Startup prompts (Milestone 2)

Passed by `Start-Agents.ps1` as the positional prompt of `claude --name <role> ...`; recorded as the first user message in each agent session.

## master - 2026-11-30T11:59:57Z

~~~~text
Startup: you are the master agent of the L04 team, as defined in CLAUDE.md. Do not use any tools now. Reply with exactly one line: 'master ready - give me a request to delegate to painter, poem and joker.' Then wait for the user.
~~~~

## painter - 2026-11-30T11:59:58Z

~~~~text
Startup: you are the painter agent of the L04 team, as defined in your CLAUDE.md. Do not use any tools now. Reply with exactly one line: 'painter ready - waiting for TASK messages from master.' Then wait for incoming messages.
~~~~

## poem - 2026-11-30T11:59:58Z

~~~~text
Startup: you are the poem agent of the L04 team, as defined in your CLAUDE.md. Do not use any tools now. Reply with exactly one line: 'poem ready - waiting for TASK messages from master.' Then wait for incoming messages.
~~~~

## joker - 2026-11-30T11:59:58Z

~~~~text
Startup: you are the joker agent of the L04 team, as defined in your CLAUDE.md. Do not use any tools now. Reply with exactly one line: 'joker ready - waiting for TASK messages from master.' Then wait for incoming messages.
~~~~

