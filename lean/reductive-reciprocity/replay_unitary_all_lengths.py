#!/usr/bin/env python3
"""Rebuild and audit the all-length unitary certificate, offline, Python 3.8+.

Run beside the two Lean sources with Lean 4.19.0 in PATH.
An optional --mathlib DIR refers to the existing Mathlib checkout with the
sibling .lake/packages dependencies already built. No package fetch or build.
"""
from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import re
import shutil
import subprocess


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def run(args, cwd, env=None):
    result = subprocess.run(args, cwd=cwd, env=env, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True)
    require(result.returncode == 0, result.stdout + "\nFailed: " + " ".join(args))
    return result.stdout.strip()


ROOT = Path(__file__).resolve().parent
FILES = {
    "UnitaryLengths.lean": "405de0be51a6209451455df2b5f38417d374beaf5d9dccc51cfb13186c6edbe1",
    "UnitaryAllLengths.lean": "04149ebad249ec789bc13b3d6bcf6b98984f6a23caa89f7fb633b467320a3b07",
}
PIN = "c44e0c8ee63ca166450922a373c7409c5d26b00b"
NS = "ReductiveReciprocity.UnitaryLengths.AllLengths."
FLAGS = ["lean", "-DwarningAsError=true"]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def audit(output, names):
    seen = {}
    output = re.sub(r",\s*\n\s*", ", ", output)
    for line in output.splitlines():
        match = re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])", line)
        require(match, "Unparsed Lean output: " + line)
        name, deps = match.groups()
        require(name not in seen, "Duplicate result for " + name)
        seen[name] = set(deps.split(", ")) if deps else set()
        require(seen[name] <= ALLOWED, "Unexpected axioms in " + line)
    require(set(seen) == set(names), "Incomplete declaration audit")
    totals = Counter(", ".join(sorted(s)) or "none" for s in seen.values())
    print(output)
    print("Checked", len(seen), "declarations")
    for axioms, number in sorted(totals.items()):
        print(" ", number, "with", axioms)


def replay(tmp, mathlib):
    print(run(["lean", "--version"], tmp))
    require(run(["lean", "-g"], tmp) == "6caaee842e9495688c1567e78c0e68dbb96942aa", "Wrong Lean revision")
    for filename, digest in FILES.items():
        data = (ROOT / filename).read_bytes()
        require(sha256(data).hexdigest() == digest, "Unexpected source: " + filename)
        print(digest, len(data), filename)
        (tmp / filename).write_bytes(data)
    src = (tmp / "UnitaryAllLengths.lean").read_text(encoding="utf-8")
    require(not re.search(r"\b(?:sorry|admit|native_decide|axiom|unsafe|implemented_by)\b", src),
            "Disallowed placeholder, axiom or code primitive")
    decls = re.findall(r"^(abbrev|def|theorem) (\w+)", src, flags=re.MULTILINE)
    names = [NS + name for _, name in decls]
    require(len(set(names)) == len(names) == 61 and sum(k == "theorem" for k, _ in decls) == 50,
            "Declaration coverage mismatch")
    env = dict(os.environ, LEAN_PATH=str(tmp))
    print("Clean source builds with -DwarningAsError=true")
    for filename in FILES:
        out = run(FLAGS + ["-o", filename[:-5] + ".olean", filename], tmp, env)
        if out:
            print(out)
    checks = "import UnitaryAllLengths\n\n"
    checks += "".join("#print axioms " + name + "\n" for name in names)
    (tmp / "IndependentImport.lean").write_text(checks, encoding="utf-8")
    print("Independent import with --trust=0 and per-declaration audit")
    audit(run(FLAGS + ["--trust=0", "IndependentImport.lean"], tmp, env), names)
    if mathlib is not None:
        ml = mathlib.resolve()
        rev = run(["git", "rev-parse", "HEAD"], ml)
        require(rev == PIN, "Unexpected Mathlib revision")
        print("Mathlib consumer at", rev)
        dirs = [tmp, ml / ".lake/build/lib/lean"]
        dirs.extend(p / ".lake/build/lib/lean" for p in sorted(ml.parent.iterdir())
                    if p != ml and (p / ".lake/build/lib/lean").is_dir())
        env["LEAN_PATH"] = os.pathsep.join(map(str, dirs))
        consumer = """import Mathlib.Data.Multiset.Basic
import UnitaryAllLengths
open ReductiveReciprocity.UnitaryLengths ReductiveReciprocity.UnitaryLengths.AllLengths

theorem allLengthsMultiset (m : Bool) (b : Nat) (hb : 2 ≤ b) :
    (↑(weights (ordinary m b)) : Multiset Int) =
    (↑(weights (evaluation 2 b)) : Multiset Int) :=
  Quot.sound (ordinary_weights m b hb)


#print axioms allLengthsMultiset
"""
        (tmp / "MathlibConsumer.lean").write_text(consumer, encoding="utf-8")
        audit(run(FLAGS + ["MathlibConsumer.lean"], tmp, env), ["allLengthsMultiset"])
    print("PASS. The quotient formula is input. Only arithmetic consequences were checked.")


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("--mathlib", type=Path, help="pinned built Mathlib checkout")
    opts = cli.parse_args()
    require(shutil.which("lean"), "Missing lean on PATH")
    with TemporaryDirectory(prefix="unitary-check-") as folder:
        replay(Path(folder), opts.mathlib)
