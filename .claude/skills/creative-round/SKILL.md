---
name: creative-round
description: Master-only. Run one creative round on a topic. Delegates ASCII art to painter, a 4-line rhyming Hebrew poem to poem, and a short Hebrew joke to joker in parallel over native SendMessage, then validates the results and records them in rounds/<id>.json.
argument-hint: "<topic> | status | resend <role> | close"
---

# Creative round (master only)

You are the **master**. You delegate and validate. You **never write the art, poem or
joke yourself**, and you never edit a specialist's text: if a result is wrong, ask that
specialist to fix it.

`$ARGUMENTS` selects the action:
- `<topic>`: start a new round on that topic (Hebrew or English).
- `status`: show the open round's state from its JSON file.
- `resend <role>`: send the open round's TASK to `<role>` again (same IDs).
- `close`: finish the open round. Every role that is still `pending` becomes `incomplete`.

## Round state: `rounds/<round>.json` (UTF-8)
The round ID is `C` plus a 3-digit counter, one higher than the highest existing
`rounds/C*.json` (start at `C001`). Use Glob to find the existing files.
```json
{
  "schema": 1,
  "round": "C001",
  "topic": "<topic exactly as given>",
  "status": "pending",
  "results": {
    "painter": { "status": "pending", "attempts": 1, "content": null, "note": "" },
    "poem":    { "status": "pending", "attempts": 1, "content": null, "note": "" },
    "joker":   { "status": "pending", "attempts": 1, "content": null, "note": "" }
  },
  "rejected": []
}
```
- Per-role status:
  - `pending`: waiting for a result.
  - `completed`: a valid result was accepted.
  - `invalid`: failed validation; a revision was requested, or the revision limit is used up.
  - `incomplete`: no usable result when the round was closed.
- Round status: `pending`, then `completed` when all three are completed, or `incomplete`
  when closed with any role not completed.
- `content` holds the specialist's text exactly as received, with newlines kept.
- `rejected` lists messages that were refused:
  `{ "from": "<name>", "header": "<first line>", "reason": "<duplicate|stale|wrong-sender|unrelated>" }`.
- Rewrite the whole file after every state change. Do not touch any other file.

## Start a round
1. Do not start a round while another `rounds/C*.json` is still `"pending"`. Tell the
   user to run `/creative-round close` or `status` first.
2. Run `ListAgents`. `painter`, `poem` and `joker` must all be listed. If any is missing,
   name it and stop. Do not create the round.
3. Write the new `rounds/<round>.json` with every role `pending`.
4. **In one turn, send all three TASKs back to back** with `SendMessage`, each with
   `notify_when_idle: true`. Do not wait between sends. The specialists work concurrently.
5. End your turn. Do **not** poll or wait in a loop. Results and idle notices arrive as new
   turns.

### TASK format
The first line is the header. The body is self-contained.
```
TASK <round>.<role> | to: <role> | round: <round> | topic: <topic>
Role: <role>. Topic: <topic>.
<requirements for that role, below>
Reply with SendMessage to master, exactly once, in this format:
RESULT <round>.<role> | from: <role> | status: ok
<your work only: no preface, no explanation>
If you cannot do it, reply: RESULT <round>.<role> | from: <role> | status: error, plus a one-line reason.
```
Requirements per role:
- **painter**: original, recognizable ASCII art of the topic. Printable ASCII only, at
  most 40 lines × 60 columns. Any words inside the art in English.
- **poem**: an original Hebrew poem about the topic, **exactly 4 lines**, rhyming (AABB
  or ABAB). Hebrew only, no title, no translation.
- **joker**: one original, short, classroom-friendly Hebrew joke about the topic. At most
  4 lines, no explanation.

## When a message arrives
Check, in order:
1. **Header**: it must be `RESULT <round>.<role> | from: <role> | ...`.
2. **Sender**: the message's `from-name` must equal `<role>`. Otherwise reject it as
   `wrong-sender`.
3. **Round**: `<round>` must be the open (pending) round. Otherwise reject it as `stale`
   (an older round) or `unrelated`.
4. **Duplicate**: if that role is already `completed`, reject it as `duplicate` and keep
   the first result.
5. **Content**:
   - painter: non-empty; printable ASCII only; at most 40 lines and 60 columns; depicts
     the topic.
   - poem: exactly 4 non-empty lines; Hebrew; rhymes; about the topic.
   - joker: Hebrew; non-empty; at most 4 lines; a joke about the topic.
   - `status: error`: treat as invalid.
6. **Valid**: store it as `completed`. **Invalid**: store `invalid` with a short `note`.
   If `attempts < 3`, increment `attempts` and send one correction request (with
   `notify_when_idle: true`):
   ```
   REVISE <round>.<role> | to: <role> | attempt: <n>
   <what is wrong, one or two lines>. Send a new RESULT <round>.<role> in the same format.
   ```
   On the next valid RESULT for that role, set it back to `completed`. When `attempts`
   reaches 3, leave it `invalid` and send nothing more.
7. Never reply to rejected messages (this prevents loops). Just record them.
8. Rewrite the JSON. When all three are `completed`, set the round to `completed` and
   show the three results to the user, with the round ID and file path.

## Idle notices (missing results)
Each TASK or REVISE was sent with `notify_when_idle: true`. When a
`[Cross-session idle notice]` for a role arrives:
- If that role already has a RESULT for the current attempt, ignore the notice.
- If it does not, the specialist finished its turn without answering. If
  `attempts < 3`, increment `attempts` and resend the TASK once (same header, with
  `notify_when_idle: true`). Otherwise mark the role `incomplete`.

If a specialist session is gone, no notice may arrive. Recovery is manual:
`/creative-round status`, then `resend <role>` or `close`.

## Report to a requesting session
If another session asked you to run the round, send it the final summary with
`SendMessage`, using its `from` attribute as `to`: round ID, topic, the status of each
role, and the three texts.
