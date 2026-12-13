import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-!
# Finite energy-split assembly (Parseval bookkeeping piece)

Label: PURE finite assembly lemma. This is **not** Green's Theorem 12,
not Green's Lemma 14, and not the Fourier analysis on `Z_{2N+v}`.
It certifies exactly the bookkeeping step the assembly needs once a
Parseval identity and a low-frequency lower bound are supplied:
nonnegative frequency energy splits as low + high, the low part is
bounded by the total, and a low-frequency lower bound therefore
bounds any supplied total-energy upper bound. The residual wall is
unchanged: Theorem 12 low-frequency energy on `Z_{2N+v}` (Green
Lemmas 7–10, Hölder), the Parseval identity for the smoothed
indicator, Lemma 14, and the parameter/`o(1)` choice.
-/

open Finset

namespace GreenB3Assembly

variable {ι : Type*} [DecidableEq ι]

/-- Energy split: total = low-frequency part + complementary part,
for any finset of frequencies inside a finset of all frequencies. -/
theorem energy_split (E : ι → ℝ) {all low : Finset ι} (h : low ⊆ all) :
    ∑ r ∈ all, E r = (∑ r ∈ low, E r) + ∑ r ∈ all \ low, E r := by
  rw [add_comm]
  exact (Finset.sum_sdiff h).symm

omit [DecidableEq ι] in
/-- Low-frequency energy is at most total energy when every frequency
contributes nonnegative energy (e.g. `E r = ‖f̂ r‖^4`). The
nonnegativity hypothesis is load-bearing: with a negative term the
inequality fails (checker falsifier). -/
theorem low_le_total (E : ι → ℝ) (hE : ∀ r, 0 ≤ E r)
    {all low : Finset ι} (h : low ⊆ all) :
    ∑ r ∈ low, E r ≤ ∑ r ∈ all, E r :=
  Finset.sum_le_sum_of_subset_of_nonneg h (fun r _ _ => hE r)

omit [DecidableEq ι] in
/-- Assembly sandwich: a supplied low-frequency lower bound (the
Theorem 12 shape, here an explicit hypothesis) and a supplied
total-energy upper bound (the Parseval/Lemma 16 side, also explicit)
compose. Neither input is proved here. -/
theorem assembly_sandwich (E : ι → ℝ) (hE : ∀ r, 0 ≤ E r)
    {all low : Finset ι} (h : low ⊆ all) {L U : ℝ}
    (hlow : L ≤ ∑ r ∈ low, E r) (htot : ∑ r ∈ all, E r ≤ U) :
    L ≤ U :=
  hlow.trans ((low_le_total E hE h).trans htot)

/-- Parameter-error bookkeeping: if each of the three Theorem 12
error ratios is at most `ε / 3` (with `C ≥ 0` absorbed into `ε` by
the caller), the total error factor is at most `ε`. This pins the
shape `v/N + N²/(v²X) + X²/N` without choosing parameters. -/
theorem error_factor_le {a b c ε : ℝ}
    (ha : a ≤ ε / 3) (hb : b ≤ ε / 3) (hc : c ≤ ε / 3) :
    a + b + c ≤ ε := by
  have h : a + b + c ≤ ε / 3 + ε / 3 + ε / 3 :=
    add_le_add (add_le_add ha hb) hc
  have hε : ε / 3 + ε / 3 + ε / 3 = ε := by ring
  rwa [hε] at h

omit [DecidableEq ι] in
/-- Boundary control: zero energy everywhere gives equality in
`low_le_total` (the bound is not strict in general). -/
theorem low_le_total_boundary {all low : Finset ι} (_h : low ⊆ all) :
    ∑ _r ∈ low, (0 : ℝ) = ∑ _r ∈ all, (0 : ℝ) := by simp

end GreenB3Assembly

#print axioms GreenB3Assembly.energy_split
#print axioms GreenB3Assembly.low_le_total
#print axioms GreenB3Assembly.assembly_sandwich
#print axioms GreenB3Assembly.error_factor_le
