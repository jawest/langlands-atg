#!/usr/bin/env python3
"""Replay the exact simultaneous lifting minimum against existing pinned caches, with no Lake build.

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
NS = "ReductiveReciprocity.PrimePower.Sharp."
OLD = {
    "SplitSLPrimePower": "8a2cfdba94b042a1b263105fa896643c8214031781d05f3774278f6638af2885",
    "AlternatingCard": "9be864192912cffb0c2b59c10b494c30a73d0c54215ddccd2fcbf94cbf731088",
    "AlternatingSpan": "48efe2c26c2c7544fb243a6138c9d758a2d61138d19943dc434b39db536147d6",
    "ProjectiveLifts": "f7282fc8cfb62dd95fca4d257c20df624a6b13f15abad29da9dd3feb56cc9dcf",
}
NEW = ["HalfWedge", "SharpCoordinates", "Schrodinger", "SharpMinimum"]
MODULES = [Path("ReductiveReciprocity", n + ".lean") for n in [*OLD, *NEW]]
TEST = Path("TestSharpMinimum.lean")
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
    decls = re.findall(r"^(?:theorem|def|abbrev|instance|structure)\s+(\w+)", source, re.M)
    thms = re.findall(r"^theorem\s+(\w+)", source, re.M)
    commands = re.findall(r"^#print axioms " + re.escape(NS) + r"(\w+)$", test, re.M)
    require(len(set(decls)) == 113 and len(thms) == 71 and decls == commands,
            "audit coverage mismatch")
    found = re.findall(r"'([^']+)'\s+(?:depends on axioms:\s*\[([^\]]*)\]|"
                       r"does not depend on any axioms)", log)
    require([name for name, _ in found] == [NS + name for name in decls],
            "Lean axiom output missing or unexpected:\n" + log)
    allowed = {"Classical.choice", "Quot.sound", "propext"}
    counts = {}
    for name, axioms in found:
        used = {a.strip() for a in axioms.split(",") if a.strip()}
        require(used <= allowed, "unexpected dependency in " + name + ": " + axioms)
        key = ", ".join(sorted(used)) or "(none)"
        counts[key] = counts.get(key, 0) + 1
    print(log)
    print("New named declarations audited:", len(found), "including", len(thms), "theorems")
    for key, count in sorted(counts.items()):
        print("Axioms used by", count, "declarations:", key)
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
    require(len(pins) == 9, "expected the nine pinned packages")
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
        (root / MODULES[0].parent).mkdir()
        for rel in [*MODULES, TEST]:
            data = (HERE / rel).read_bytes()
            digest = hashlib.sha256(data).hexdigest()
            if rel.stem in OLD:
                require(digest == OLD[rel.stem], str(rel) + " hash mismatch")
            print(digest, rel)
            (root / rel).write_bytes(data)
        print("Four prerequisite source SHA-256 checks passed")
        source = "\n".join((root / f).read_text() for f in MODULES if f.stem in NEW)
        test = (root / TEST).read_text()
        forbidden = r"\b(?:sorry|admit|sorryAx|axiom|opaque|unsafe|native_decide)\b"
        for rel in [*MODULES, TEST]:
            require(not re.search(forbidden, (root / rel).read_text()),
                    "forbidden token in " + str(rel))
        env = dict(os.environ)
        env["LEAN_PATH"] = os.pathsep.join([str(root)] + libs)
        version = run([compiler, "--version"], root, env)
        print(version)
        require("version 4.19.0," in version and LEAN in version, "wrong Lean version")
        for rel in MODULES:
            log = run([compiler, "-o", str(rel.with_suffix(".olean")), str(rel)], root, env)
            require(not log, "unexpected compiler diagnostics:\n" + log)
            print("Compiled", rel, flush=True)
        test_log = run([compiler, str(TEST)], root, env)
        require("warning:" not in test_log, test_log)
        require(len(re.findall(r"^example\b", test, re.M)) == 8, "missing test")
        audit(source, test, test_log)
        print("All eight sharpness examples elaborated")
        print("PASS")


if __name__ == "__main__":
    main()
