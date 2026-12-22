"""Add the two AI2.8b permissions if missing. Safe to run more than once. Run from the project root."""
import json
from pathlib import Path

path = Path("backend/src/ezee_portal/permission_matrix.json")
NEW = [
    {"id": "learning.experiment", "category": "learning", "label": "Run a learning experiment in the sandbox",
     "risk": 2, "permission": 2, "reversible": True, "requires_sandbox": True, "uses_budget": False},
    {"id": "learning.promote", "category": "learning", "label": "Promote a tested learning proposal",
     "risk": 2, "permission": 3, "reversible": True, "requires_sandbox": False, "uses_budget": False},
]
text = path.read_bytes().decode("utf-8")
have = {op["id"] for op in json.loads(text)["operations"]}
missing = [op for op in NEW if op["id"] not in have]
if not missing:
    print("Nothing to do: both permissions are already there.")
else:
    start = text.index('{"id": "learning.propose"')
    end = text.index("\n", start)
    line = text[start:end].rstrip("\r")
    newline = "\r\n" if text[end - 1] == "\r" else "\n"
    comma = "" if line.endswith(",") else ","
    body = ("," + newline).join("    " + json.dumps(op) for op in missing)
    stop = start + len(line)
    result = text[:stop] + comma + newline + body + ("," if not comma else "") + text[stop:]
    json.loads(result)
    path.write_bytes(result.encode("utf-8"))
    print("Added: " + ", ".join(op["id"] for op in missing))
