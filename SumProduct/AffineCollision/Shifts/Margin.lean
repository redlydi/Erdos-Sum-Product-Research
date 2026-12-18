import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import V9

set_option linter.unusedSimpArgs false

/-! Exact eventual integer cutoffs for the physical Shifts walk.
The hypotheses are only the size estimates on the actual good list and its
arithmetic records. The degree and pruning gaps are derived, not assumed. -/

namespace AffineCollision
open Filter

theorem eventually_physicalShift_gap (B : ℕ) :
    ∀ᶠ N : ℕ in atTop, ∀ b good cap : ℕ, 1 ≤ b → b ≤ N ^ B →
      (b : ℝ) / 2 * (N : ℝ) ^ (2 - (1:ℝ)/300000) ≤ (good : ℝ) →
      (cap : ℝ) ≤ (N : ℝ) ^ (4 * (B+2:ℕ) / 100000 + (1:ℝ)) →
      ∃ d : ℕ, d * (2*b) < good ∧ cap * (2*b) < (d - 2^(1+(B+2)))^(B+2) := by
  let k : ℕ := B+2
  let a : ℝ := 2 - 1/300000
  let e : ℝ := 4 * (k : ℝ) / 100000 + 1
  let r : ℝ := a * (k : ℝ) - ((B : ℝ) + e)
  have ha : 0 < a := by norm_num [a]
  have hr : 0 < r := by
    dsimp [r,a,e,k]
    push_cast
    have := Nat.cast_nonneg (α := ℝ) B
    linarith
  have tN : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have ta := (tendsto_rpow_atTop ha).comp tN
  have tr := (tendsto_rpow_atTop hr).comp tN
  filter_upwards [eventually_gt_atTop (0:ℕ),
    ta.eventually_gt_atTop (16*((2:ℝ)^(1+k)+1)),
    tr.eventually_gt_atTop (2*(16:ℝ)^k)] with N hN hlarge hgap
  change 16*((2:ℝ)^(1+k)+1) < (N:ℝ)^a at hlarge
  change 2*(16:ℝ)^k < (N:ℝ)^r at hgap
  intro b good cap hb hbN hgood hcap
  have hN0 : (0:ℝ) < N := by exact_mod_cast hN
  have hb0 : (0:ℝ) < b := by exact_mod_cast hb
  have hcap' : (cap : ℝ) ≤ (N:ℝ)^e := by simpa [e,k] using hcap
  have hgood' : (b:ℝ)/2*(N:ℝ)^a ≤ (good:ℝ) := hgood
  let d : ℕ := ⌊(N:ℝ)^a/8⌋₊
  let cut : ℕ := 2^(1+k)
  have hdle : (d:ℝ) ≤ (N:ℝ)^a/8 :=
    Nat.floor_le (by positivity)
  have hdgt : (N:ℝ)^a/8 < (d:ℝ)+1 := Nat.lt_floor_add_one _
  have hcut : (cut:ℝ) = (2:ℝ)^(1+k) := by simp [cut]
  have habs : (0:ℝ) < (N:ℝ)^a := Real.rpow_pos_of_pos hN0 _
  have hd : (N:ℝ)^a/16 ≤ (d:ℝ) - (cut:ℝ) := by
    rw [hcut]
    have aux (A C D : ℝ) (h1 : 16*(C+1) < A) (h2 : A/8 < D+1) :
        A/16 ≤ D-C := by linarith
    exact aux _ _ _ hlarge hdgt
  have hdc : cut ≤ d := by
    have hh : (cut:ℝ) ≤ d := by linarith
    exact_mod_cast hh
  have hp : (N:ℝ)^a/16 ≤ ((d-cut : ℕ):ℝ) := by
    rw [Nat.cast_sub hdc]
    exact hd
  refine ⟨d, ?_, ?_⟩
  · have hh : (d:ℝ)*(2*b) < (good:ℝ) := calc
      _ ≤ ((N:ℝ)^a/8)*(2*b) := mul_le_mul_of_nonneg_right hdle (by positivity)
      _ = ((N:ℝ)^a/4)*(b:ℝ) := by ring
      _ < (b:ℝ)/2*(N:ℝ)^a := by
        have half (A : ℝ) (h : 0 < A) : A/4 < A/2 := by linarith
        have h14 := half _ habs
        convert mul_lt_mul_of_pos_right h14 hb0 using 1; ring
      _ ≤ _ := hgood'
    exact_mod_cast hh
  · have hbN' : (b:ℝ) ≤ (N:ℝ)^B := by exact_mod_cast hbN
    have hex : (N:ℝ) ^ ((B:ℝ)+e) * (N:ℝ)^r = (N:ℝ)^(a*(k:ℝ)) := by
      rw [← Real.rpow_add hN0]
      congr 1
      dsimp [r]
      ring
    have hpower : (2*(N:ℝ)^((B:ℝ)+e)) < ((N:ℝ)^a/16)^k := by
      rw [div_pow, ← Real.rpow_mul_natCast hN0.le]
      apply (lt_div_iff₀ (by positivity : 0 < (16:ℝ)^k)).mpr
      calc
        _ = ((N:ℝ)^((B:ℝ)+e))*(2*(16:ℝ)^k) := by ring
        _ < ((N:ℝ)^((B:ℝ)+e))*(N:ℝ)^r :=
          mul_lt_mul_of_pos_left hgap (Real.rpow_pos_of_pos hN0 _)
        _ = _ := hex
    have htotal : (cap : ℝ)*(2*b) < ((d-cut:ℕ):ℝ)^k := calc
      _ ≤ (N:ℝ)^e*(2*(N:ℝ)^B) := by gcongr
      _ = 2*(N:ℝ)^((B:ℝ)+e) := by
        have haux : (N:ℝ)^((B:ℝ)+e) = (N:ℝ)^B*(N:ℝ)^e := by
          rw [Real.rpow_add hN0, Real.rpow_natCast]
        rw [haux]
        ring
      _ < ((N:ℝ)^a/16)^k := hpower
      _ ≤ _ := pow_le_pow_left₀ (by positivity) hp _
    exact_mod_cast htotal

#print axioms eventually_physicalShift_gap
end AffineCollision
