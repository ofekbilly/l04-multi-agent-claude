# 16 - This request: document all original prompts

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T12:29:55Z |
| Milestone | Docs |
| Source | Development (operator) session, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
Before handing over the project to my collaborator, complete the mandatory prompt documentation required by our lecturer.

1. Create a dedicated `prompts/` directory in the repository.
2. Retrieve the complete chronological history of actual user prompts from the current conversation and any previous sessions used to develop this project, starting from milestone 1.
3. Save each prompt verbatim in a separate, sequentially numbered Markdown file with a descriptive filename.
4. Include follow-up instructions, correction requests, troubleshooting prompts, handoff instructions, and this documentation request itself.
5. Where available, document the actual task instructions exchanged between the master and specialist agents in a separate `prompts/agent-communication/` subdirectory.
6. Create `prompts/README.md` containing a chronological index, the purpose of each prompt, and its corresponding milestone.
7. Verify that all implemented Skills are tracked by Git and reference their locations in the prompt index.
8. Update the root README.md and HANDOFF.md to reference the prompt documentation. Instruct future development sessions to preserve new user prompts in this directory.

Important:
- Preserve the original wording, including mistakes, corrections, and iterations.
- Retrieve the actual prompts from local session history when necessary.
- Do not reconstruct, improve, summarize, or fabricate historical prompts.
- Explicitly identify any missing or inaccessible prompts.
- Redact only sensitive information, credentials, and unnecessary personal paths, marking each redaction clearly.
- Do not commit raw session transcripts or unrelated conversations.
- Do not begin milestone 5 or modify existing functionality.

Verify completeness, commit the changes with the message "Document original prompts and multi-agent engineering workflow", and push to origin/main.

Report the number of prompts recovered, any missing prompts, the files created, the commit hash, and confirmation that the remote repository is synchronized.

Execute everything now.
~~~~
