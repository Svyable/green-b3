# green-b3 — Erdős #241, Green's B₃ route

## Exact target
Formal Conjectures `Erdos241.erdos_241.variants.upper_bound`: B₃ sets
(repeated summands allowed) in `[1,N]` have size
`≤ ((7/2)^(1/3) + o(1)) N^(1/3)` (Green 2001, Theorem 17).
This repo does **not** claim the full bound yet.

## What is proved here (PURE pieces, one pin)
Lean **v4.36.0 + Mathlib v4.36.0** (`lean-toolchain`, `lakefile.toml`),
`-DwarningAsError=true`, zero sorry, standard axioms only
(`propext`, `Classical.choice`, `Quot.sound`), CI replay + axiom audit:

- `lean/GreenGamma.lean` — analytic constant: `γ(p) > 1/7` for
  Green's `p(x)=5/2-40(x-1/2)^4` (eq. (25); quadratic variant is a
  checker falsifier), Fourier amplitudes eq. (26), constant map
  `(1+γ)/2 > 4/7`, `4/(1+γ) < 7/2`, `8/(1+γ) < 7`, plus the
  conditional Theorem 6/12/11/13/17 interface (statement pinned,
  implications proved, inputs explicit hypotheses).
  Provenance: unsolved-math-lab PR #166 head `d79f446`.
- `lean/GreenB3Core.lean` — combinatorial core: Lemma 16
  `#{a+b-c-d=x} ≤ 2|A|(1+#{a-c=x})`, triple-count bound,
  `|A|³ ≤ 18N`, energy identities, ℕ-multiset → ℤ `IsB3` bridge.
  Provenance: erdos-30 PR #63 head `5a197f6` (was v4.35.0-rc2;
  replayed here at the one v4.36.0 pin).
- `lean/EnergyAssembly.lean` — finite energy-split assembly
  (Parseval bookkeeping): total = low + high, low ≤ total for
  nonnegative frequency energy, assembly sandwich, error-factor
  bound. Not Theorem 12, not Lemma 14.

Checkers (exact, positive/falsifier/boundary, `python3 -O` clean):
`check.py`, `check_gamma.py`, `check_green_b3.py`, `check_assembly.py`.
Replay: `./build.sh` (needs Mathlib cache: `lake exe cache get`).

## External CLAIM audit
`nil-commits/Arithmetica4` claims `((699/200)^(1/3)+ε)N^(1/3)`.
Statement matches FC modulo `f N 3` unfolding; beats Green, not
White (≈3.4805); Apache-2.0; proof **not** replayed or copied.
See `ARITHMETICA4-AUDIT.md`.

## Residual / next flip
Theorem 12 low-frequency energy on `Z_{2N+v}` (Green Lemmas 7–10,
Hölder step), Parseval for the smoothed indicator, Lemma 14, and
parameter/`o(1)` assembly → Theorem 17. Exact flip: formalize the
`Z_{2N+v}` Fourier setup + Parseval identity so `assembly_sandwich`
inputs become theorems, or independently replay Arithmetica4 at
v4.33.1 (promotion test in the audit doc).

## Labels
PURE pieces / conditional interface / written assembly. Classical
Green (2001) formalization lane — not novel mathematics, no
priority claim. No Palomar/upstream submission from this repo.
