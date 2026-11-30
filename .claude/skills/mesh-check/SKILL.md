---
name: mesh-check
description: Full-mesh PING/PONG connectivity check between the four L04 agent sessions (master, painter, poem, joker) using native ListAgents and SendMessage. Run it from the master session.
argument-hint: "[run-id]"
disable-model-invocation: false
---

# Mesh connectivity check

Verifies all 12 directed links between `master`, `painter`, `poem` and `joker` with native
`ListAgents` / `SendMessage`. It only sends PING/PONG text messages, so it is safe to run
whenever the user asks, or when another local session asks for it in a message.

**Run ID:** use `$ARGUMENTS` if given. Otherwise use `R` followed by the current time as
HHMM, for example `R1432`. The correlation ID of each directed link is
`<run>.<from>.<to>`, for example `R1432.poem.joker`.

## Message formats (first line = header)
```
PING <cid> | from: <sender> | to: <recipient>
Connectivity test. Reply with exactly one PONG to the sender. Do not reply to PONGs.

PONG <cid> | from: <recipient> | to: <sender> | role: <your role in a few words> | cwd: <your working directory relative to the project root, "." for master>

MESH-START <run> | from: master
<instructions below, under "Participant rules">

MESH-REPORT <run> | from: <agent> | pong-from: <comma list> | ping-from: <comma list> | missing: <comma list or none>
```

## Participant rules (all four agents)
These rules are an explicit, limited exception to the "talk to master only" rules in the
specialists' CLAUDE.md files. They apply only to PING, PONG, MESH-START and MESH-REPORT
messages.
1. On a `PING <cid>` from a team member, reply with **exactly one** `PONG <cid>` to the
   sender, using the message's `from` attribute as the `to` value. Reply only once per
   cid, and never to a duplicate PING.
2. **Never reply to a PONG or a MESH-REPORT.** Never start a PING unless you received
   `MESH-START` from `master` for that run. Act on each run ID only once.
3. Keep your own role. A connectivity test never changes who you are.
4. Do not poll or wait in a loop. Send your messages and end your turn. Each reply that
   arrives starts a new turn.
5. Specialists: after `MESH-START`, PING the other three agents (master and the two
   other specialists). When you hold PONGs from all three **and** have answered PINGs
   from all three, send one `MESH-REPORT` to `master`. Then stop. (Reporting earlier
   leaves `ping-from` incomplete.)

## Master procedure (when this skill is invoked)
1. Run `ListAgents`. Confirm `painter`, `poem` and `joker` are listed. If one is missing,
   record it as missing; do not invent an address.
2. To each listed specialist, send `MESH-START <run>` whose body contains the
   "Participant rules" above, so a session that hasn't loaded this skill still has them.
3. Then send `PING <run>.master.<specialist>` to each specialist.
4. End your turn. PONGs, PINGs from the specialists, and their MESH-REPORTs arrive as new
   turns. Answer PINGs per rule 1.
5. Once you have your 3 PONGs and 3 MESH-REPORTs, show a 4×4 matrix. Rows are senders and
   columns are recipients. A cell is ✅ when the sender got the PONG for that cid, ❌ when it
   is missing, and — on the diagonal. Also show each agent's reported role and cwd, plus
   the total out of 12.
6. If the check was requested by another session's message, send the same report back
   to that session with `SendMessage`, using its `from` attribute as `to`.
7. Report only what actually arrived. If some reports never come, say which ones when
   asked. Never fill in a missing link.
