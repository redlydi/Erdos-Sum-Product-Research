import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-! The budget for the *static* catalogue of viable cells. A parent enters
only if it contains enough physical records; it need not be a stopped node
at every frequency. -/

namespace Dot3AC.SlopesStaticCatalogue

open scoped BigOperators

theorem packed_parents {X P : Type*} [DecidableEq X] (S : Finset X)
    (Q : Finset P) (members : P → Finset X) (L U : ℝ)
    (hsub : ∀ i ∈ Q, members i ⊆ S)
    (hdisj : Q.toSet.PairwiseDisjoint members)
    (hL : ∀ i ∈ Q, L ≤ (members i).card) (hU : (S.card : ℝ) ≤ U) :
    (Q.card : ℝ) * L ≤ U := by
  calc
    (Q.card : ℝ) * L = ∑ _i ∈ Q, L := by simp
    _ ≤ ∑ i ∈ Q, ((members i).card : ℝ) := Finset.sum_le_sum hL
    _ = ((Q.biUnion members).card : ℝ) := by
      exact_mod_cast (Finset.card_biUnion hdisj).symm
    _ ≤ S.card := by
      exact_mod_cast Finset.card_le_card (Finset.biUnion_subset.mpr hsub)
    _ ≤ U := hU

/-- All feasible cells are drawn from the union of per-parent catalogues.
Parent families are separately disjoint at each of the d levels. -/
theorem catalogue_card {X P C : Type*} [DecidableEq X] [DecidableEq C]
    (d : ℕ) (S : Finset X) (parents : Fin d → Finset P)
    (members : Fin d → P → Finset X) (cells : Fin d → P → Finset C)
    (L U K : ℝ) (hL : 0 < L) (hK : 0 ≤ K) (hU : (S.card : ℝ) ≤ U)
    (hsub : ∀ i p, p ∈ parents i → members i p ⊆ S)
    (hdisj : ∀ i, (parents i).toSet.PairwiseDisjoint (members i))
    (hparent : ∀ i p, p ∈ parents i → L ≤ (members i p).card)
    (hcell : ∀ i p, p ∈ parents i → ((cells i p).card : ℝ) ≤ K) :
    ((Finset.univ.biUnion (fun i => (parents i).biUnion (cells i))).card : ℝ)
      ≤ (d : ℝ) * ((U / L) * K) := by
  have layer (i : Fin d) : (((parents i).biUnion (cells i)).card : ℝ) ≤ (U / L) * K := by
    have hp : ((parents i).card : ℝ) ≤ U / L := (le_div_iff₀ hL).mpr
      (packed_parents S (parents i) (members i) L U (hsub i) (hdisj i) (hparent i) hU)
    calc
      _ ≤ ∑ p ∈ parents i, ((cells i p).card : ℝ) := by
        exact_mod_cast Finset.card_biUnion_le
      _ ≤ ∑ _p ∈ parents i, K := Finset.sum_le_sum (hcell i)
      _ = ((parents i).card : ℝ) * K := by simp
      _ ≤ (U / L) * K := mul_le_mul_of_nonneg_right hp hK
  calc
    _ ≤ ∑ i : Fin d, (((parents i).biUnion (cells i)).card : ℝ) := by
      exact_mod_cast Finset.card_biUnion_le
    _ ≤ ∑ _i : Fin d, (U / L) * K := Finset.sum_le_sum (fun i _ => layer i)
    _ = _ := by simp

/-- Round-VI block-key exponents. The finitely many levels cost at most .002. -/
theorem calibrated_catalogue {N U : ℝ} (d : ℕ) (hN : 1 < N)
    (hd : (d : ℝ) ≤ N ^ (2 / 1000 : ℝ))
    (hcat : U ≤ (d : ℝ) *
      ((N ^ (52 / 100 : ℝ) / N ^ (512 / 1000 : ℝ)) * N ^ (2 / 1000 : ℝ))) :
    U ≤ N ^ (12 / 1000 : ℝ) := by
  have hn := zero_lt_one.trans hN
  refine hcat.trans ?_
  calc
    _ ≤ N ^ (2 / 1000 : ℝ) *
        ((N ^ (52 / 100 : ℝ) / N ^ (512 / 1000 : ℝ)) * N ^ (2 / 1000 : ℝ)) := by
          exact mul_le_mul_of_nonneg_right hd (by positivity)
    _ = _ := by
      rw [← Real.rpow_sub hn, ← Real.rpow_add hn, ← Real.rpow_add hn]
      congr 1; norm_num

end Dot3AC.SlopesStaticCatalogue

#print axioms Dot3AC.SlopesStaticCatalogue.packed_parents
#print axioms Dot3AC.SlopesStaticCatalogue.catalogue_card
#print axioms Dot3AC.SlopesStaticCatalogue.calibrated_catalogue
