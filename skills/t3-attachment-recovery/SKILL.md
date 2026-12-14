---
name: t3-attachment-recovery
description: Recover attachments needed from a T3 Code thread when MCP history lacks the file information or access needed to continue work. Conversation reading stays with MCP.
---

# T3 attachment recovery

Resolve the requested thread through T3 MCP and read the relevant messages. Inspect relevant activity when it may contain an attachment path or recorded file contents; follow pagination or text offsets when that evidence is truncated. Use a dedicated attachment retrieval tool if the live tool catalog provides one.

A usable local path in MCP output is enough to open the original file directly. Recorded output can answer a question about previously observed text, but does not establish original bytes, encoding, or trailing newlines. An assistant's image description is not independent inspection of the image.

## Missing attachment information

On the thread's host, list files directly under `~/.t3/userdata/attachments/` (or the active T3 data directory's `attachments/`). Derive the filename prefix from the thread ID using [T3 Code's storage rule](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/attachmentStore.ts) (`toSafeThreadAttachmentSegment`).

1. Trim whitespace and lowercase the ID. Replace runs outside `[a-z0-9_-]` with a hyphen and collapse repeated hyphens.
2. Strip leading and trailing hyphens and underscores. Take the first 80 characters, then strip trailing hyphens and underscores again.
3. If empty, use the helper. Otherwise append a hyphen and match this prefix literally. For example, `mcp:launch:abc` becomes `mcp-launch-abc-`.

Sibling threads can share a prefix after truncation. For truncated or known shared prefixes, verify the original thread with the helper even if only one file matches.

Otherwise use a sole match directly only when independent evidence ties it to the request. Check any known attachment ID, type, size and expected content. For example, inspect the only image when the user asks for the sole screenshot of a specific dialog. A unique filename alone cannot identify a particular message. Never choose by timestamp or directory order.

For zero or multiple candidates, a mismatch or uncertain identity, run the bundled Python helper before selecting a file:

```powershell
python "$env:USERPROFILE/.agents/skills/t3-attachment-recovery/scripts/find_attachments.py" --thread-id '<exact-thread-id>'
```

What the helper needs on the machine is in [SETUP.md](SETUP.md).

Use `--message-id` to narrow a known message, or `--context-id` for the final ID in a `t3-context://v1/file/file_...` reference. Context IDs and attachment storage IDs differ; the helper joins them through message metadata. Pass the original thread ID to `--thread-id`, keeping all colons intact.

The helper reads `~/.t3/userdata/statev2.sqlite` in SQLite read-only mode, inspects its schema, and emits only attachment metadata and matching local paths. It prefers V2 message rows even when legacy projections coexist. It does not export conversations or inspect provider sessions.

For a different T3 data directory, supply `--db '<absolute-database-path>'`; attachments are sought beside that database. Use an old `state.sqlite` only when the requested attachment belongs to legacy storage. The helper supports its legacy message table, including context metadata when present. An empty result in V2 is not a reason to silently substitute potentially stale legacy history. Schema errors require narrow read-only inspection before adapting the helper; preserve the database and WAL files.

## Retrieve and verify

When using the helper, match the returned message ID, filename, context ID, and attachment ID to the request. The helper lists exact storage-ID filename candidates; it reports ambiguity rather than choosing among multiple files. Resolve ambiguity with available metadata before opening a candidate. Missing files mean metadata was recovered but original content remains unavailable.

Open the matched original with an appropriate reader; inspect images using an image-viewing tool. Keep originals intact. Report whether you recovered metadata, read the original file, or relied on recorded output, and identify any requested attachments still missing. Continue the user's task once the necessary attachments are available.
