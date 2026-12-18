import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

/-! Deterministic bounded-depth stopping for the actual finite block-key tree.
The signal at a vertex is a norm, not a count or a conditional mass. -/

namespace Dot3AC.SlopesSpectralStop

open scoped BigOperators

/-- At each step take a child carrying a fixed fraction of the parent signal,
or stop. A signal strictly above the terminal cap after all losses rules out
running out of levels. The children may depend on the vertex and depth. -/
theorem exists_stop {X : Type*} (sig : X → ℝ)
    (child : ℕ → X → Finset X) (good : ℕ → X → Prop)
    (d : ℕ) (u : X) (r s cap : ℝ)
    (hr : 0 < r) (hr₁ : r ≤ 1) (hs : 0 < s)
    (hstart : s ≤ sig u) (hu : good 0 u)
    (hgood : ∀ i x y, good i x → y ∈ child i x → good (i + 1) y)
    (hend : ∀ x, good d x → sig x ≤ cap)
    (hmargin : cap < r ^ d * s) :
    ∃ i < d, ∃ x, good i x ∧ r ^ d * s ≤ sig x ∧
      ∀ y ∈ child i x, sig y < r * sig x := by
  classical
  by_contra! h
  have step (i : ℕ) (hi : i < d) {x : X} (hx : good i x)
      (hsx : r ^ i * s ≤ sig x) :
      ∃ y, good (i + 1) y ∧ r ^ (i + 1) * s ≤ sig y := by
    have hpow : r ^ d ≤ r ^ i := pow_le_pow_of_le_one hr.le hr₁ hi.le
    have hf : r ^ d * s ≤ sig x :=
      (mul_le_mul_of_nonneg_right hpow hs.le).trans hsx
    obtain ⟨y, hy, hys⟩ := h i hi x hx hf
    refine ⟨y, hgood i x y hx hy, ?_⟩
    calc
      r ^ (i + 1) * s = r * (r ^ i * s) := by rw [pow_succ]; ring
      _ ≤ r * sig x := mul_le_mul_of_nonneg_left hsx hr.le
      _ ≤ sig y := hys
  have path : ∀ i ≤ d, ∃ x, good i x ∧ r ^ i * s ≤ sig x := by
    intro i
    induction i with
    | zero => intro _; exact ⟨u, hu, by simpa using hstart⟩
    | succ i ih =>
      intro hi
      have hid : i < d := Nat.lt_of_succ_le hi
      obtain ⟨x, hx, hsx⟩ := ih hid.le
      exact step i hid hx hsx
  obtain ⟨x, hx, hsx⟩ := path d le_rfl
  exact (not_le_of_gt hmargin) (hsx.trans (hend x hx))

/-- If every child has small relative signal, but their signals dominate the
parent signal, then many children exceed an absolute cutoff. No probabilistic
independence of children is used. -/
theorem large_children {X : Type*} (D : Finset X) (a : X → ℝ)
    (s r t : ℝ) (hs : 0 < s) (hr : 0 < r)
    (htri : s ≤ ∑ j ∈ D, a j)
    (hstop : ∀ j ∈ D, a j ≤ r * s)
    (hsmall : (D.card : ℝ) * t ≤ s / 2) (ht : 0 ≤ t) :
    ∃ H ⊆ D, (∀ j ∈ H, t ≤ a j) ∧ (1 : ℝ) / (2 * r) ≤ H.card := by
  classical
  let H := D.filter (fun j => t ≤ a j)
  let L := D.filter (fun j => ¬ t ≤ a j)
  refine ⟨H, Finset.filter_subset _ _, fun j hj => (Finset.mem_filter.mp hj).2, ?_⟩
  have hsplit : (∑ j ∈ H, a j) + ∑ j ∈ L, a j = ∑ j ∈ D, a j := by
    exact Finset.sum_filter_add_sum_filter_not D (fun j => t ≤ a j) a
  have hlow : (∑ j ∈ L, a j) ≤ s / 2 := by
    calc
      (∑ j ∈ L, a j) ≤ ∑ _j ∈ L, t :=
        Finset.sum_le_sum (fun j hj => (lt_of_not_ge (Finset.mem_filter.mp hj).2).le)
      _ = (L.card : ℝ) * t := by simp
      _ ≤ (D.card : ℝ) * t :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast Finset.card_filter_le _ _) ht
      _ ≤ s / 2 := hsmall
  have hhi : (∑ j ∈ H, a j) ≤ (H.card : ℝ) * (r * s) := by
    calc
      (∑ j ∈ H, a j) ≤ ∑ _j ∈ H, r * s :=
        Finset.sum_le_sum (fun j hj => hstop j (Finset.mem_filter.mp hj).1)
      _ = (H.card : ℝ) * (r * s) := by simp
  have hprod : (1 / (2 * r) : ℝ) * (r * s) ≤ (H.card : ℝ) * (r * s) := by
    have heq : (1 / (2 * r)) * (r * s) = s / 2 := by field_simp; ring
    rw [heq]
    linarith
  exact le_of_mul_le_mul_right hprod (mul_pos hr hs)

/-- A partition of a genuinely large complex sum into at most C pieces has a
piece retaining the recorded absolute threshold. -/
theorem exists_large_piece {I : Type*} (pieces : Finset I) (z : I → ℂ)
    (C : ℕ) (t : ℝ) (ht : 0 < t) (hC : 0 < C) (hcard : pieces.card ≤ C)
    (h : (C : ℝ) * t ≤ ‖∑ i ∈ pieces, z i‖) :
    ∃ i ∈ pieces, t ≤ ‖z i‖ := by
  classical
  by_contra! hn
  have hc : (0 : ℝ) < C := by exact_mod_cast hC
  have hne : pieces.Nonempty := by
    by_contra hnone
    have he : pieces = ∅ := Finset.not_nonempty_iff_eq_empty.mp hnone
    rw [he, Finset.sum_empty, norm_zero] at h
    exact (not_le_of_gt (mul_pos hc ht)) h
  have hs : (∑ i ∈ pieces, ‖z i‖) < (pieces.card : ℝ) * t := by
    simpa using Finset.sum_lt_sum_of_nonempty hne (fun i hi => hn i hi)
  have hc' : (pieces.card : ℝ) * t ≤ (C : ℝ) * t :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) ht.le
  exact (not_le_of_gt (hs.trans_le hc')) (h.trans (norm_sum_le _ _))

end Dot3AC.SlopesSpectralStop

#print axioms Dot3AC.SlopesSpectralStop.exists_stop
#print axioms Dot3AC.SlopesSpectralStop.large_children
#print axioms Dot3AC.SlopesSpectralStop.exists_large_piece
