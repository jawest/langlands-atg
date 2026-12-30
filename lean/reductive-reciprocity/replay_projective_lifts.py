#!/usr/bin/env python3
"""Replay simultaneous projective lifts against existing pinned caches, with no Lake build.

Python 3.9+, git and the pinned Lean compiler are required. The optional
--project is the directory containing a prepared .lake and lake-manifest.json.
No download, cache update, repository write or unrelated project import is performed.
"""

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory

PIN = "c44e0c8ee63ca166450922a373c7409c5d26b00b"
LEAN = "6caaee842e94"
NS = "ReductiveReciprocity.PrimePower.Lifting."
BASE = Path("ReductiveReciprocity/SplitSLPrimePower.lean")
BASE_HASH = "8a2cfdba94b042a1b263105fa896643c8214031781d05f3774278f6638af2885"
CARD = Path("ReductiveReciprocity/AlternatingCard.lean")
CARD_HASH = "9be864192912cffb0c2b59c10b494c30a73d0c54215ddccd2fcbf94cbf731088"
SPAN = Path("ReductiveReciprocity/AlternatingSpan.lean")
SPAN_HASH = "48efe2c26c2c7544fb243a6138c9d758a2d61138d19943dc434b39db536147d6"
SOURCE = Path("ReductiveReciprocity/ProjectiveLifts.lean")
TEST = Path("TestProjectiveLifts.lean")
HERE = Path(__file__).resolve().parent


def require(value, message):
    if not value:
        raise SystemExit(message)


def run(cmd, cwd, env=None):
    proc = subprocess.run(cmd, cwd=cwd, env=env, text=True,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    require(proc.returncode == 0, proc.stdout or "command failed: " + str(cmd[0]))
    return proc.stdout.strip()


def audit(source, test, log):
    decls = re.findall(r"^(?:theorem|def|abbrev|instance)\s+(\w+)", source, re.M)
    commands = re.findall(r"^#print axioms " + re.escape(NS) + r"(\w+)$", test, re.M)
    require(len(decls) == 22 and decls == commands, "audit coverage mismatch")
    found = re.findall(r"'([^']+)'\s+depends on axioms:\s*\[([^\]]*)\]", log)
    require([name for name, _ in found] == [NS + name for name in decls],
            "Lean axiom output missing or unexpected:\n" + log)
    allowed = {"Classical.choice", "Quot.sound", "propext"}
    for name, axioms in found:
        used = {a.strip() for a in axioms.split(",")}
        require(used <= allowed, "unexpected dependency in " + name + ": " + axioms)
    print(log)
    print("Named declarations audited:", len(found))
    print("Axiom allowlist:", ", ".join(sorted(allowed)))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--project", type=Path, default=HERE)
    ap.add_argument("--lean", default="lean")
    args = ap.parse_args()
    project = args.project.resolve()
    compiler = shutil.which(args.lean)
    require(compiler, "Lean executable not found")
    compiler = os.path.abspath(compiler)
    toolchain = (project / "lean-toolchain").read_text().strip()
    require(toolchain == "leanprover/lean4:v4.19.0", "wrong project toolchain")
    manifest = json.loads((project / "lake-manifest.json").read_text())
    packages = manifest["packages"]
    pins = {p["name"]: p["rev"] for p in packages}
    require(pins.get("mathlib") == PIN, "wrong mathlib manifest pin")
    package_root = project / manifest.get("packagesDir", ".lake/packages")
    libs = []
    for name, rev in sorted(pins.items()):
        package = package_root / name
        actual = run(["git", "rev-parse", "HEAD"], package)
        require(actual == rev, "wrong checkout: " + name)
        lib = package / ".lake/build/lib/lean"
        if lib.is_dir():
            libs.append(str(lib))
    print("Mathlib:", PIN)
    print("Package HEADs matching the manifest:", len(pins))
    with TemporaryDirectory(prefix="split-sl-prime-power-") as temp:
        root = Path(temp)
        (root / "lean-toolchain").write_text(toolchain + "\n")
        (root / SOURCE.parent).mkdir()
        for rel in [BASE, CARD, SPAN, SOURCE, TEST]:
            data = (HERE / rel).read_bytes()
            if rel == CARD:
                require(hashlib.sha256(data).hexdigest() == CARD_HASH, "cardinality module hash mismatch")
            if rel == SPAN:
                require(hashlib.sha256(data).hexdigest() == SPAN_HASH, "span module hash mismatch")
            if rel == BASE:
                require(hashlib.sha256(data).hexdigest() == BASE_HASH, "trace module hash mismatch")
            print(hashlib.sha256(data).hexdigest(), rel)
            (root / rel).write_bytes(data)
        source, test = [(root / f).read_text() for f in (SOURCE, TEST)]
        forbidden = r"\b(?:sorry|admit|sorryAx|axiom|opaque|unsafe|native_decide)\b"
        require(not re.search(forbidden, "\n".join((root / f).read_text() for f in [BASE, CARD, SPAN, SOURCE, TEST])), "forbidden token in Lean files")
        env = dict(os.environ)
        env["LEAN_PATH"] = os.pathsep.join([str(root)] + libs)
        version = run([compiler, "--version"], root, env)
        print(version)
        require("version 4.19.0," in version and LEAN in version, "wrong Lean version")
        for rel in [BASE, CARD, SPAN, SOURCE]:
            log = run([compiler, "-o", str(rel.with_suffix(".olean")), str(rel)], root, env)
            require(not log, "unexpected compiler diagnostics:\n" + log)
            print("Compiled", rel)
        test_log = run([compiler, str(TEST)], root, env)
        require("warning:" not in test_log, test_log)
        require(len(re.findall(r"^example\b", test, re.M)) == 4, "missing test")
        audit(source, test, test_log)
        print("All four projective-lift and centralizer tests elaborated")
        print("PASS")


if __name__ == "__main__":
    main()
