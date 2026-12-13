# green-b3 — Erdős #241, Green’s B₃ route

Territory staked Dec 13, 2026: consolidate the two split pieces of Green’s
B₃ upper-bound route that were living in other repos, under one exact label.

## Exact target
Formal Conjectures `Erdos241.erdos_241.variants.upper_bound`: B₃ sets
(repeated summands allowed) in `[1,N]` have size `O(N^{1/3})` with Green’s
constant route. This repo does **not** claim the full bound yet.

## What is proved (PURE pieces, provenance)
- Analytic constant: `γ(p) > 1/7` for Green’s `p(x)=5/2-40(x-1/2)^4`,
  Lean exit 0, zero sorry, standard axioms —
  [unsolved-math-lab PR #166](https://github.com/Svyable/unsolved-math-lab/pull/166) head `d79f446`.
- Combinatorial core: Green Lemma 16 integer core, CI pass —
  [erdos-30 PR #63](https://github.com/Svyable/erdos-30/pull/63) head `5a197f6`.

## Residual / next flip
Theorem 12 low-frequency energy + Parseval/Lemma 14 + parameter/`o(1)`
assembly. Port both Lean pieces here at one pinned toolchain and replay
before any merge claim. External CLAIM `nil-commits/Arithmetica4` asserts a
stronger constant; not independently verified, audit may outrank re-proving.

## Labels
PURE pieces / conditional interface / written assembly. Classical Green
(2001) formalization lane — not novel mathematics, no priority claim.
`check.py` mirrors the constant arithmetic exactly (Fraction integral,
quadratic falsifier); it is not the Lean proof.
