#!/bin/bash
# One-pin replay: Lean v4.36.0 + Mathlib v4.36.0 (lean-toolchain/lakefile.toml).
# Uses lake's Mathlib cache when available; CI runs `lake exe cache get` first.
set -euo pipefail
cd "$(dirname "$0")"
for f in lean/GreenGamma.lean lean/GreenB3Core.lean lean/EnergyAssembly.lean; do
  echo "== $f"
  lake env lean -DwarningAsError=true "$f"
done
python3 -O check.py
python3 -O check_green_b3.py
python3 -O check_gamma.py
python3 -O check_assembly.py
echo "ALL REPLAY PASS"
