"""Validate the harness repository using Python 3.11+ standard-library modules."""

import argparse
import json
import os
import re
import subprocess
import sys
import tomllib
from pathlib import Path
from urllib.parse import unquote, urlsplit


ROOT = Path(__file__).resolve().parents[1]
NAME = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")
LINK = re.compile(r'\]\(\s*(?:<([^>]+)>|([^\s)]+))(?:\s+"[^"]*")?\s*\)')
DEFINITION = re.compile(r'^\s{0,3}\[([^\]]+)\]:\s*(?:<([^>]+)>|(\S+))')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def skill_name(path):
    lines = path.read_text(encoding="utf-8").splitlines()
    require(lines and lines[0] == "---" and "---" in lines[1:], "missing YAML header")
    end = lines.index("---", 1)
    fields = {}
    for line in lines[1:end]:
        key, separator, value = line.partition(": ")
        require(separator and key in {"name", "description"} and key not in fields,
                "expected unique single-line name and description fields")
        # The portable harness uses plain names and plain or JSON-quoted descriptions.
        if value.startswith('"'):
            value = json.loads(value)
        else:
            require(re.fullmatch(r"[A-Za-z0-9][^\t]*", value) and
                    not re.search(r":(?:\s|$)|\s#", value) and
                    value.lower() not in {"true", "false", "null"} and not value.isdecimal(),
                    f"use a double-quoted string for {key}")
        require(isinstance(value, str) and value.strip(), f"empty or non-string {key}")
        fields[key] = value
    name = fields.get("name", "")
    require(name == path.parent.name and NAME.fullmatch(name) and len(name) <= 64,
            "name must match its lowercase hyphenated directory")
    require(0 < len(fields.get("description", "")) <= 1024, "missing or too long description")
    require(any(line.strip() for line in lines[end + 1:]), "empty skill body")
    return name


def role_name(path):
    with path.open("rb") as source:
        role = tomllib.load(source)
    for key in ("name", "description", "developer_instructions"):
        require(isinstance(role.get(key), str) and role[key].strip(), f"missing role {key}")
    require(role["name"] == path.stem and NAME.fullmatch(role["name"]),
            "role name must match its lowercase hyphenated filename")
    return role["name"]


def limits(path):
    with path.open("rb") as source:
        table = tomllib.load(source).get("agents", {})
    aliases = {"max_threads", "max_concurrent_threads_per_session"} & table.keys()
    require(len(aliases) == 1, "expected one agent concurrency limit")
    for key in (*aliases, "max_depth"):
        require(type(table.get(key)) is int and table[key] > 0, f"invalid {key}")


def prose(path):
    fence = ""
    for line in path.read_text(encoding="utf-8").splitlines():
        match = re.match(r"^ {0,3}(`{3,}|~{3,})(.*)$", line)
        if match:
            marker, suffix = match.groups()
            if not fence:
                fence = marker
            elif marker.startswith(fence) and not suffix.strip():
                fence = ""
            continue
        if not fence:
            yield line


def anchors(path):
    seen = set()
    for line in prose(path):
        heading = re.match(r"^ {0,3}#{1,6}\s+(.+?)\s*#*\s*$", line)
        if heading:
            base = re.sub(r"[^\w -]", "", heading[1].lower()).replace(" ", "-")
            anchor = base
            suffix = 1
            while anchor in seen:
                anchor = f"{base}-{suffix}"
                suffix += 1
            seen.add(anchor)
    return seen


def inspect_link(path, target, boundary):
    parsed = urlsplit(target)
    if parsed.scheme in {"http", "https", "mailto"}:
        return
    require(not parsed.scheme and not parsed.netloc and not parsed.path.startswith("/"),
            f"expected a portable relative link: {target}")
    dest = (path.parent / unquote(parsed.path)).resolve() if parsed.path else path
    require(dest.is_relative_to(boundary) and dest.exists(), f"missing or out-of-scope link: {target}")
    # Windows resolves case-insensitively. Check the spelling for case-sensitive checkouts.
    spelling = Path(os.path.abspath(path.parent / unquote(parsed.path))) if parsed.path else path
    while spelling != boundary:
        require(spelling.name in {p.name for p in spelling.parent.iterdir()},
                f"link capitalization differs from disk: {target}")
        spelling = spelling.parent
    if parsed.fragment and dest.suffix.lower() == ".md":
        require(unquote(parsed.fragment) in anchors(dest), f"missing Markdown heading: {target}")


def markdown(path, boundary):
    references = {}
    uses = set()
    for line in prose(path):
        line = re.sub(r"(`+).*?\1", "", line)
        definition = DEFINITION.match(line)
        if definition:
            label = definition[1].casefold()
            require(label not in references, f"duplicate link definition: {label}")
            references[label] = definition[2] or definition[3]
            continue
        for link in LINK.finditer(line):
            inspect_link(path, link[1] or link[2], boundary)
        for label, reference in re.findall(r"\[([^\]]+)\]\[([^\]]*)\]", line):
            uses.add((reference or label).casefold())
    for target in references.values():
        inspect_link(path, target, boundary)
    require(not (uses - references.keys()), f"undefined Markdown references: {sorted(uses - references.keys())}")


def inventory(files, root):
    skills, agents = {}, {}
    for path in sorted(files):
        try:
            if path.suffix == ".md":
                markdown(path, root)
            if path.name == "SKILL.md":
                registry, name = skills, skill_name(path)
            elif path.suffix == ".toml" and path.parent.name == "agents":
                registry, name = agents, role_name(path)
            else:
                continue
            require(name not in registry, f"duplicate {name} also in {registry.get(name)}")
            registry[name] = path.relative_to(root)
        except (ValueError, OSError) as error:
            raise ValueError(f"{path.relative_to(root)}: {error}") from error
    return skills, agents


def validate(staged_root):
    # Include working-tree additions before review and respect repository ignores.
    listed = subprocess.check_output(["git", "ls-files", "-z", "--cached", "--others",
                                      "--exclude-standard"], cwd=ROOT)
    files = [ROOT / os.fsdecode(name) for name in listed.split(b"\0") if name]
    files = [path for path in files if path.exists()]
    skills, agents = inventory(files, ROOT)
    limits(ROOT / "config/agent-limits.toml.example")
    for skills_dir in {p.parent.parent for p in files if p.name == "SKILL.md"}:
        for entry in skills_dir.iterdir():
            if entry.is_dir():
                require((entry / "SKILL.md").is_file(), f"incomplete skill directory: {entry}")
    require(skills and agents, "expected skills and agents")
    stacks = sorted(p for p in (ROOT / "templates").iterdir() if p.is_dir())
    require(stacks, "no project templates")
    for stack in stacks:
        for item in ("AGENTS.md", "docs/ARCHITECTURE.md", "docs/CODING_STANDARDS.md", "docs/TESTING.md"):
            require((stack / item).is_file(), f"{stack.name}: missing {item}")
        # Shared pages are referenced by their installed paths so the same text
        # works in a staged project. Check these code-formatted paths as well.
        router = (stack / "AGENTS.md").read_text(encoding="utf-8")
        for rel in re.findall(r"`(docs/[\w./-]+\.md)`", router):
            require((stack / rel).is_file() or (ROOT / "shared" / rel).is_file(),
                    f"{stack.name}: unresolved staged documentation path {rel}")
    if staged_root:
        projects = [p for p in staged_root.resolve().iterdir() if p.is_dir()]
        require({s.name for s in stacks} <= {p.name for p in projects}, "missing staged template")
        for project in projects:
            inventory([p for p in project.rglob("*") if p.is_file()], project)
            router = (project / "AGENTS.md").read_text(encoding="utf-8")
            for rel in re.findall(r"`(docs/[\w./-]+\.md)`", router):
                require((project / rel).is_file(), f"{project.name}: missing staged document {rel}")
    print(f"PASS: {len(stacks)} template sources, {len(skills)} unique skills, "
          f"{len(agents)} unique roles, configuration TOML and local Markdown links.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--staged-root", type=Path, help="directory containing staged projects")
    try:
        validate(parser.parse_args().staged_root)
    except (ValueError, OSError, subprocess.CalledProcessError) as problem:
        sys.exit(str(problem))
