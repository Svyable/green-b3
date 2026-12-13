# External CLAIM audit: nil-commits/Arithmetica4 B₃ bound

Date: Dec 13, 2026. Label: **CLAIM, not ours, not independently
verified.** No code was copied from it into this repo, and its proof
was not built or replayed here. This is a statement/license audit only.

## What was read (text only)

- Repo `nil-commits/Arithmetica4`, main head
  `7761646c406726d6cff80b04037c7420577545fa`, pushed 2026-11-27.
- License: Apache-2.0 (`LICENSE`, GitHub license detection agrees).
  Reuse with attribution/NOTICE would be license-compatible, but
  license compatibility is not verification; nothing is reused here.
- Toolchain: `leanprover/lean4:v4.33.1` (not this repo's v4.36.0 pin).
- `Challenge.lean` states `sidon_b3_upper_bound_beats_green` with
  `sorry` (as it does for all 46 challenge statements);
  `Solution.lean` restates it and discharges it by importing
  `RHDirect.PPL088_Main`. The repo claims 0 sorry / 0 custom axioms /
  leanchecker PASS in its README/description. **Unverified by us.**

## Statement match

Their statement: for every `ε > 0`, eventually in `N`, every
`A ⊆ [1,N]` whose triple sums are unique as multisets satisfies
`|A| ≤ ((699/200)^(1/3) + ε) · N^(1/3)`.

- B₃ hypothesis: the ℕ-multiset form — exactly the form our
  `GreenB3.isB3_image_natCast` bridges to the ℤ `IsB3` used by
  Lemma 16. No definitional mismatch found at statement level.
- Target: Formal Conjectures `Erdos241.erdos_241.variants.upper_bound`
  is `∃ ε = o(1), ∀ᶠ N, f N 3 ≤ ((7/2)^(1/3) + ε N) N^(1/3)`.
  Since `699/200 = 3.495 < 7/2`, their ∀ε form would imply the FC
  variant modulo unfolding `f N 3` as the maximum B₃ cardinality.
- Constant context: `699/200` beats Green (3.5) but **not** White
  (2024): FC `upper_bound_white` has `(2/0.574636066)^(1/3)` with
  `2/0.574636066 ≈ 3.4805 < 3.495`. So even if verified, this is a
  stronger-than-Green formalization, not a new record constant.

## Verdict / next flip

Statement: matches (stronger constant, same B₃ notion).
License: Apache-2.0, compatible in principle.
Proof status: **CLAIM** — promotion requires an independent replay
at its v4.33.1 pin (build `RHDirect.PPL088_Main`, zero sorry,
`#print axioms` standard three) plus the `f N 3` unfolding bridge.
Until then it neither blocks nor substitutes for the Green route
pieces in this repo; audit/replay may outrank re-proving Theorem 12
only after that replay passes.
