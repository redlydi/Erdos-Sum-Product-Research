import SumProduct.Arithmetic.NativeBlockPool

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Digits

namespace AffineCollision.QiuV11.NativeTree

noncomputable section

def candidatePool (H : Sample.Table) (Δ : ℚ → Plane) (F : Finset ℚ)
    (d : ℕ) (s : ℝ) : Finset (ℕ × Finset ℚ) :=
  (Finset.range d).biUnion (fun j => (blockCandidatePool H Δ F j s).image (Prod.mk j))

lemma candidate_pool_mem {H : Sample.Table} {Δ : ℚ → Plane} {F X : Finset ℚ}
    {d j : ℕ} {s : ℝ} (hj : j < d) (hx : X ∈ blockCandidatePool H Δ F j s) :
    (j,X) ∈ candidatePool H Δ F d s :=
  Finset.mem_biUnion.mpr ⟨j,Finset.mem_range.mpr hj,Finset.mem_image_of_mem _ hx⟩

theorem candidate_pool_calibrated {H : Sample.Table} {Δ : ℚ → Plane} {F : Finset ℚ}
    {d K : ℕ} {N : ℝ} (hn : 1 < N)
    (hF : (F.card : ℝ) ≤ N ^ (52/100 : ℝ))
    (hl : H.Limited Δ F d K) (hd : (d:ℝ) ≤ N ^ (2/1000 : ℝ))
    (hbranch : ∀ j < d, ((K ^ (H.block j).card : ℕ) : ℝ) ≤ N ^ (2/1000 : ℝ)) :
    ((candidatePool H Δ F d (N ^ (514/1000 : ℝ))).card : ℝ) ≤ N ^ (1/100 : ℝ) := by
  let s := N ^ (514/1000 : ℝ)
  have hn0 := zero_lt_one.trans hn
  have hs : 0 < s := Real.rpow_pos_of_pos hn0 _
  have hheavy (j : ℕ) : ((heavyPieces F (prefixKey H j) s).card : ℝ) ≤ N ^ (6/1000 : ℝ) := by
    have hc := (le_div_iff₀ hs).mpr ((heavy_pieces_card_mul F (prefixKey H j) s).trans hF)
    have he : N ^ (52/100 : ℝ) / s = N ^ (6/1000 : ℝ) := by
      unfold s
      rw [← Real.rpow_sub hn0]
      congr 1; norm_num
    rwa [he] at hc
  have hpool (j : ℕ) (hj : j < d) :
      (((blockCandidatePool H Δ F j s).image (Prod.mk j)).card : ℝ) ≤ N ^ (8/1000 : ℝ) := by
    have hcard := (Finset.card_image_le (f := Prod.mk j)).trans (block_candidate_card hj hl s)
    calc
      _ ≤ ((heavyPieces F (prefixKey H j) s).card : ℝ) * ((K ^ (H.block j).card : ℕ) : ℝ) := by
        exact_mod_cast hcard
      _ ≤ N ^ (6/1000 : ℝ) * N ^ (2/1000 : ℝ) :=
        mul_le_mul (hheavy j) (hbranch j hj) (by positivity) (by positivity)
      _ = _ := by rw [← Real.rpow_add hn0]; congr 1; norm_num
  have hcard := Finset.card_biUnion_le (s := Finset.range d)
    (t := fun j => (blockCandidatePool H Δ F j s).image (Prod.mk j))
  calc
    _ ≤ ∑ j ∈ Finset.range d, (((blockCandidatePool H Δ F j s).image (Prod.mk j)).card : ℝ) := by
      unfold candidatePool
      exact_mod_cast hcard
    _ ≤ ∑ _j ∈ Finset.range d, N ^ (8/1000 : ℝ) :=
      Finset.sum_le_sum (fun j hj => hpool j (Finset.mem_range.mp hj))
    _ = (d:ℝ) * N ^ (8/1000 : ℝ) := by simp
    _ ≤ N ^ (2/1000 : ℝ) * N ^ (8/1000 : ℝ) :=
      mul_le_mul_of_nonneg_right hd (by positivity)
    _ = _ := by rw [← Real.rpow_add hn0]; congr 1; norm_num

#print axioms candidate_pool_calibrated

end
end AffineCollision.QiuV11.NativeTree
