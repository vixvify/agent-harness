"""Check local Codex skill discovery without starting a model turn or running the installer."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import threading

ROOT = Path(__file__).resolve().parents[1]


def query(process, request_id, method, params):
    process.stdin.write(json.dumps({"id": request_id, "method": method, "params": params}) + "\n")
    process.stdin.flush()
    for line in process.stdout:
        reply = json.loads(line)
        if reply.get("id") == request_id:
            if "error" in reply:
                raise RuntimeError(f"{method} failed: {reply['error']}")
            return reply["result"]
    raise RuntimeError(f"Codex stopped before replying to {method}")


def run(cli, shell):
    with tempfile.TemporaryDirectory(prefix="harness-discovery-") as directory:
        temp = Path(directory)
        home = temp / "home"
        home.mkdir()
        env = dict(os.environ, CODEX_HOME=str(home), USERPROFILE=str(home), HOME=str(home))
        expected = {}
        for stack in sorted((ROOT / "templates").iterdir()):
            if not stack.is_dir():
                continue
            project = temp / stack.name
            subprocess.run([shell, "-NoProfile", "-File", str(ROOT / "scripts/Stage-Project.ps1"),
                            "-Stack", stack.name, "-Destination", str(project)], cwd=temp,
                           env=env, check=True, stdout=subprocess.DEVNULL)
            (project / ".git").mkdir()
            skills = project / ".agents/skills"
            for skill in (ROOT / "global/skills").iterdir():
                if skill.is_dir():
                    shutil.copytree(skill, skills / skill.name)
            expected[project] = {path.parent.name: path.resolve() for path in skills.glob("*/SKILL.md")}

        version = subprocess.check_output([cli, "--version"], cwd=temp, env=env, text=True).strip()
        process = subprocess.Popen([cli, "app-server", "--listen", "stdio://"], cwd=temp, env=env,
                                   text=True, encoding="utf-8", stdin=subprocess.PIPE,
                                   stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
        timeout = threading.Timer(45, process.kill)
        timeout.start()
        try:
            query(process, 1, "initialize", {"clientInfo": {"name": "harness-discovery", "version": "1"}})
            process.stdin.write('{"method":"initialized"}\n')
            process.stdin.flush()
            data = query(process, 2, "skills/list", {"cwds": list(map(str, expected)), "forceReload": True})
            seen = set()
            names = set()
            for entry in data["data"]:
                project = Path(entry["cwd"]).resolve()
                wanted = expected[project]
                found = {item["name"]: Path(item["path"]).resolve() for item in entry["skills"]
                         if Path(item["path"]).resolve().is_relative_to(project) and item.get("enabled", True)}
                if found != wanted or entry.get("errors"):
                    raise ValueError(f"{project.name}: native skill inventory mismatch or discovery errors")
                seen.add(project)
                names.update(found)
                print(f"{project.name}: {len(found)} enabled fixture skills")
            if seen != set(expected):
                raise ValueError("Codex omitted a fixture project")
            print(f"{version}: discovered {len(names)} distinct harness skills across {len(seen)} fixtures.")
        finally:
            timeout.cancel()
            process.kill()
            process.wait()
            process.stdin.close()
            process.stdout.close()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--codex", default="codex.exe")
    parser.add_argument("--shell", default="pwsh")
    args = parser.parse_args()
    run(args.codex, args.shell)
