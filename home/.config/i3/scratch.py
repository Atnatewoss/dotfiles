#!/usr/bin/env python3
"""i3 has no minimize. This hides the focused window in the scratchpad and
brings it back tiled, on the workspace it was hidden from."""
import json
import os
import subprocess
import sys

STATE = os.path.join(os.environ.get("XDG_RUNTIME_DIR") or "/tmp", "i3-scratch")
SCRATCH = "__i3_scratch"


def i3(*args):
    subprocess.run(["i3-msg", "-q", *args], check=False)


def tree():
    out = subprocess.run(["i3-msg", "-t", "get_tree"], capture_output=True, text=True).stdout
    return json.loads(out)


def walk(node, ws=None):
    if node.get("type") == "workspace":
        ws = node.get("name")
    yield node, ws
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        yield from walk(child, ws)


def load():
    try:
        with open(STATE) as f:
            return [line.split() for line in f if line.split()]
    except FileNotFoundError:
        return []


def save(entries):
    with open(STATE, "w") as f:
        f.writelines(" ".join(entry) + "\n" for entry in entries)


def hide():
    for con, ws in walk(tree()):
        if con.get("focused") and con.get("window"):
            if ws == SCRATCH:
                return
            was_float = str(con.get("floating", "")).endswith("_on")
            save(load() + [[str(con["id"]), ws, "1" if was_float else "0"]])
            i3(f"[con_id={con['id']}] move scratchpad")
            return


def restore(limit=None):
    entries = load()
    restored = 0
    while entries and (limit is None or restored < limit):
        con_id, ws, was_float = entries.pop()
        save(entries)  # persist before acting, so a crash cannot leave stale entries
        con, current = next(
            ((c, w) for c, w in walk(tree()) if c.get("id") == int(con_id)), (None, None)
        )
        if con is None:
            continue  # closed while it was hidden
        if current == SCRATCH:
            i3(f"[con_id={con_id}] scratchpad show")
        if current != ws:
            i3(f"[con_id={con_id}] move container to workspace {ws}")
            i3(f"workspace {ws}")
        if was_float == "0":
            i3(f"[con_id={con_id}] floating disable")
        restored += 1


{"hide": hide, "show": lambda: restore(1), "showall": restore}[sys.argv[1]]()
