"""Resolve one T3 thread's attachment metadata to local files, read-only."""

import argparse
import json
from pathlib import Path
import sqlite3
import sys


def message_attachments(connection, thread_id, message_id):
    tables = {row[0] for row in connection.execute(
        "SELECT name FROM sqlite_master WHERE type = 'table'"
    )}
    v2 = "orchestration_v2_projection_messages"
    legacy = "projection_thread_messages"
    table = v2 if v2 in tables else legacy
    columns = {row[1] for row in connection.execute(f"PRAGMA table_info({table})")}
    required = {"thread_id", "message_id", "payload_json" if table == v2 else "attachments_json"}
    if not required <= columns:
        raise ValueError(f"Unsupported attachment schema: {table}; columns={sorted(columns)}")
    fields = "payload_json" if table == v2 else "attachments_json, " + (
        "context_json" if "context_json" in columns else "NULL"
    )
    query = f"SELECT message_id, {fields} FROM {table} WHERE thread_id = ?"
    parameters = [thread_id]
    if message_id is not None:
        query += " AND message_id = ?"
        parameters.append(message_id)
    for row in connection.execute(query, parameters):
        if table == v2:
            payload = json.loads(row[1])
        else:
            payload = {"attachments": json.loads(row[1] or "[]"),
                       "context": json.loads(row[2] or "null")}
        yield row[0], payload.get("attachments") or [], (payload.get("context") or {}).get("records") or []


def find_attachments(database, thread_id, message_id=None, context_id=None):
    attachment_dir = database.parent / "attachments"
    files = list(attachment_dir.iterdir()) if attachment_dir.is_dir() else []
    results = []
    connection = sqlite3.connect(database.as_uri() + "?mode=ro", uri=True)
    try:
        for source_id, attachments, records in message_attachments(connection, thread_id, message_id):
            by_id = {entry["id"]: dict(entry) for entry in attachments}
            for record in records:
                if record.get("attachmentId"):
                    by_id.setdefault(record["attachmentId"], {
                        "id": record["attachmentId"], "name": record.get("name"),
                        "mimeType": record.get("mimeType"), "sizeBytes": record.get("sizeBytes"),
                    })
            for storage_id, entry in by_id.items():
                context_ids = [record["contextId"] for record in records
                               if record.get("attachmentId") == storage_id and record.get("contextId")]
                if context_id is not None and context_id not in context_ids:
                    continue
                candidates = sorted(str(path.resolve()) for path in files
                                    if path.is_file() and (path.name == storage_id or
                                                          path.name.startswith(storage_id + ".")))
                results.append({
                    "messageId": source_id, "attachmentId": storage_id,
                    "contextIds": context_ids, "name": entry.get("name"),
                    "mimeType": entry.get("mimeType"), "sizeBytes": entry.get("sizeBytes"),
                    "status": "found" if len(candidates) == 1 else "ambiguous" if candidates else "missing",
                    "paths": candidates,
                })
    finally:
        connection.close()
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--thread-id", required=True)
    parser.add_argument("--message-id")
    parser.add_argument("--context-id", help="Context ID, e.g. file_<uuid>, not its full URI")
    parser.add_argument("--db", type=Path, default=Path.home() / ".t3/userdata/statev2.sqlite")
    args = parser.parse_args()
    database = args.db.expanduser().resolve()
    try:
        results = find_attachments(database, args.thread_id, args.message_id, args.context_id)
    except (OSError, sqlite3.Error, ValueError, KeyError, TypeError, AttributeError) as error:
        print(f"Attachment lookup failed: {error}", file=sys.stderr)
        return 1
    print(json.dumps({"database": str(database), "threadId": args.thread_id,
                      "attachments": results}, ensure_ascii=True, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
