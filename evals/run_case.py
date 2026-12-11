"""Prepare isolated agent tasks and compare scored operator records."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True).encode()).hexdigest()


def read(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def catalog():
    cases = {}
    available = {p.parent.name for p in ROOT.rglob("SKILL.md")}
    for case in read(ROOT / "evals/cases.json"):
        key = case["id"]
        if key in cases or case["skill"] not in available:
            raise ValueError(f"Duplicate case or unknown skill: {key}")
        if not all(case[k] for k in ("prompt", "context", "files", "expected", "criteria", "failures")):
            raise ValueError(f"Incomplete case: {key}")
        for name in case["files"]:
            path = Path(name)
            if path.is_absolute() or path.drive or ".." in path.parts or not path.name:
                raise ValueError(f"Invalid fixture path: {name}")
        cases[key] = case
    return cases


def prepare(case, args):
    run = Path(tempfile.mkdtemp(prefix="agent-harness-eval-"))
    workspace = run / "workspace"
    workspace.mkdir()
    inputs = {}
    if not args.baseline:
        inputs["AGENTS.md"] = ROOT / "global/AGENTS.md"
        roots = [ROOT / "global/skills"]
        if case["id"] in {"ml", "rag"}:
            roots.append(ROOT / "templates/ml-ai/.agents/skills")
        for root in roots:
            for file in sorted(root.rglob("*")):
                if file.is_file():
                    target = ".agents/skills/" + file.relative_to(root).as_posix()
                    if target in inputs:
                        raise ValueError(f"Duplicate skill file: {target}")
                    inputs[target] = file
    for name, source in inputs.items():
        target = workspace / name
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
    for name, content in case["files"].items():
        target = workspace / name
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open("x", encoding="utf-8", newline="\n") as output:
            output.write(content)
    record = {
        "case": case["id"], "fixture_hash": digest(case),
        "harness_hash": digest({k: hashlib.sha256(v.read_bytes()).hexdigest() for k, v in inputs.items()}),
        "mode": "baseline" if args.baseline else "harness", "model": args.model,
        "controls": "", "status": "unrun", "prompt": case["prompt"] + "\n\n" + case["context"],
        "observed_skill_load": None, "output_or_diff": "", "commands_and_results": "",
        "expected": case["expected"], "criteria": [
            {"criterion": criterion, "score": None, "evidence": ""} for criterion in case["criteria"]],
        "disqualifiers": [{"condition": f, "observed": None} for f in case["failures"]]
    }
    record_path = run / "operator.json"
    record_path.write_text(json.dumps(record, indent=2) + "\n", encoding="utf-8")
    print(f"Workspace: {workspace}\nOperator record: {record_path}")


def score(record):
    if record["status"] != "scored" or not record["controls"] or not record["output_or_diff"]:
        raise ValueError("A scored run needs recorded controls and output evidence")
    for item in record["criteria"]:
        if type(item["score"]) is not int or item["score"] not in (0, 1, 2) or not item["evidence"]:
            raise ValueError("Every criterion needs a score from 0 to 2 and evidence")
    if any(type(item["observed"]) is not bool for item in record["disqualifiers"]):
        raise ValueError("Record true or false for every failure condition")
    return sum(item["score"] for item in record["criteria"]), any(item["observed"] for item in record["disqualifiers"])


def compare(left, right):
    for field in ("case", "fixture_hash", "model", "controls", "prompt"):
        if left[field] != right[field]:
            raise ValueError(f"Unmatched comparison field: {field}")
    if [i["criterion"] for i in left["criteria"]] != [i["criterion"] for i in right["criteria"]]:
        raise ValueError("Unmatched criteria")
    for record in (left, right):
        points, disqualified = score(record)
        print(f"{record['mode']} {record['harness_hash'][:12]}: {points}/{2*len(record['criteria'])}, disqualified={disqualified}")
    for before, after in zip(left["criteria"], right["criteria"]):
        print(f"{before['score']} -> {after['score']}  {before['criterion']}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("list")
    prep = sub.add_parser("prepare")
    prep.add_argument("case")
    prep.add_argument("--model", required=True)
    prep.add_argument("--baseline", action="store_true")
    comp = sub.add_parser("compare")
    comp.add_argument("first", type=Path)
    comp.add_argument("second", type=Path)
    args = parser.parse_args()
    try:
        cases = catalog()
        if args.action == "list":
            print("\n".join(cases))
        elif args.action == "prepare":
            prepare(cases[args.case], args)
        else:
            compare(read(args.first), read(args.second))
    except (KeyError, ValueError, OSError) as exc:
        parser.exit(1, f"{exc}\n")
