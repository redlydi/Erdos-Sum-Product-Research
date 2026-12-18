import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

set_option linter.style.haveILetI false

/-! Exact finite-frequency compression for the rational-Slopes Fourier proof.
The probe is chosen *after* fixing a finite testing set, not as an embedding
of an entire higher-rank group into the integers. -/

namespace AffineCollision.FiniteProbe
open scoped BigOperators

def eval {n : ℕ} (a : Fin n → ℤ) : (Fin n → ℤ) →+ ℤ where
  toFun x := ∑ i, a i * x i
  map_zero' := by simp
  map_add' x y := by simp [mul_add, Finset.sum_add_distrib]

@[simp] theorem eval_apply {n : ℕ} (a x : Fin n → ℤ) :
    eval a x = ∑ i, a i*x i := rfl

theorem finite_separation (n : ℕ) (S : Finset (Fin n → ℤ)) :
    ∃ a : Fin n → ℤ, Set.InjOn (eval a) (S : Set (Fin n → ℤ)) := by
  classical
  induction n with
  | zero =>
    exact ⟨fun _ => 0, fun x _ y _ _ => Subsingleton.elim x y⟩
  | succ n ih =>
    let tail : (Fin (n+1) → ℤ) → (Fin n → ℤ) := fun x j => x j.succ
    obtain ⟨a, ha⟩ := ih (S.image tail)
    let score : (Fin (n+1) → ℤ) → ℤ := fun x => eval a (tail x)
    let C : ℤ := ∑ x ∈ S, |score x|
    let D : ℤ := 2*C+1
    have hC : 0 ≤ C := Finset.sum_nonneg fun x _ => abs_nonneg (score x)
    have hD : 0 < D := by dsimp [D]; omega
    refine ⟨Fin.cons D a, ?_⟩
    intro x hx y hy hxy
    have hxS : x ∈ S := hx
    have hyS : y ∈ S := hy
    have hxabs : |score x| ≤ C :=
      Finset.single_le_sum (fun z _ => abs_nonneg (score z)) hxS
    have hyabs : |score y| ≤ C :=
      Finset.single_le_sum (fun z _ => abs_nonneg (score z)) hyS
    have hw : ∀ z : Fin (n+1) → ℤ, eval (Fin.cons D a) z = D*z 0 + score z := by
      intro z
      simp only [eval_apply, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, score, tail]
    rw [hw, hw] at hxy
    have hhead : x 0 = y 0 := by
      rcases lt_trichotomy (x 0) (y 0) with h | h | h
      · have hb : x 0 + 1 ≤ y 0 := by omega
        have hg := mul_le_mul_of_nonneg_left hb hD.le
        have h1 := le_abs_self (score x)
        have h2 := neg_le_abs (score y)
        dsimp [D] at *
        nlinarith
      · exact h
      · have hb : y 0 + 1 ≤ x 0 := by omega
        have hg := mul_le_mul_of_nonneg_left hb hD.le
        have h1 := le_abs_self (score y)
        have h2 := neg_le_abs (score x)
        dsimp [D] at *
        nlinarith
    have hs : score x = score y := by rw [hhead] at hxy; exact add_left_cancel hxy
    have ht : tail x = tail y :=
      ha (Finset.mem_image_of_mem tail hxS) (Finset.mem_image_of_mem tail hyS) hs
    funext j
    refine Fin.cases hhead (fun j => congrFun ht j) j

def shortSums {n : ℕ} (S : Finset (Fin n → ℤ)) : ℕ → Finset (Fin n → ℤ)
  | 0 => {0}
  | k+1 =>
    shortSums S k ∪
      (S.product (shortSums S k)).image (fun x => x.1+x.2)

theorem shortSums_zero {n : ℕ} (S : Finset (Fin n → ℤ)) (k : ℕ) :
    0 ∈ shortSums S k := by
  induction k with
  | zero => simp [shortSums]
  | succ k ih => exact Finset.mem_union.mpr (Or.inl ih)

theorem sum_mem_shortSums {n : ℕ} (S : Finset (Fin n → ℤ)) :
    ∀ xs : List (Fin n → ℤ), (∀ x ∈ xs, x ∈ S) → xs.sum ∈ shortSums S xs.length := by
  intro xs
  induction xs with
  | nil => simp [shortSums]
  | cons x xs ih =>
    intro hx
    have hxS : x ∈ S := hx _ List.mem_cons_self
    have ht := ih (fun y hy => hx _ (List.mem_cons_of_mem _ hy))
    apply Finset.mem_union.mpr
    right
    exact Finset.mem_image.mpr ⟨(x,xs.sum), Finset.mem_product.mpr ⟨hxS, ht⟩, rfl⟩

theorem shortSums_mono {n : ℕ} (S : Finset (Fin n → ℤ)) (i j : ℕ) (h : i ≤ j) :
    shortSums S i ⊆ shortSums S j := by
  induction h with
  | refl => exact fun _ h => h
  | step h ih => exact fun _ ht => Finset.mem_union.mpr (Or.inl (ih ht))

/-- One integer additive character index retains exactly all signed equations
that have first been put in the fixed finite word envelope. -/
theorem preserves_word_collisions {n : ℕ} (S : Finset (Fin n → ℤ)) (k : ℕ) :
    ∃ a : Fin n → ℤ, ∀ xs ys : List (Fin n → ℤ),
      xs.length ≤ k → ys.length ≤ k →
      (∀ x ∈ xs, x ∈ S) → (∀ y ∈ ys, y ∈ S) →
      (eval a xs.sum = eval a ys.sum ↔ xs.sum = ys.sum) := by
  obtain ⟨a, ha⟩ := finite_separation n (shortSums S k)
  refine ⟨a, fun xs ys hx hy hxS hyS => ⟨?_, congrArg (eval a)⟩⟩
  exact ha (shortSums_mono S _ _ hx (sum_mem_shortSums S xs hxS))
    (shortSums_mono S _ _ hy (sum_mem_shortSums S ys hyS))

/-- The characters may be sampled on an actual finite cyclic group: choose
the modulus only after all expression differences to be tested are fixed. -/
theorem finite_cyclic_separation (n : ℕ) (S : Finset (Fin n → ℤ)) :
    ∃ (M : ℕ) (_ : 0 < M) (z : (Fin n → ℤ) →+ ZMod M),
      Set.InjOn z (S : Set (Fin n → ℤ)) := by
  classical
  obtain ⟨a, ha⟩ := finite_separation n S
  let B : ℕ := ∑ p ∈ S.product S, (eval a p.2 - eval a p.1).natAbs
  let M := B+1
  let z : (Fin n → ℤ) →+ ZMod M :=
    (Int.castRingHom (ZMod M)).toAddMonoidHom.comp (eval a)
  refine ⟨M, by omega, z, ?_⟩
  intro u hu v hv he
  apply ha hu hv
  change (eval a u : ZMod M) = (eval a v : ZMod M) at he
  have hd := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ M).mp he
  let D := eval a v - eval a u
  change (M:ℤ) ∣ D at hd
  have hDN : M ∣ D.natAbs := by
    simpa using Int.natAbs_dvd_natAbs.mpr hd
  have hbound : D.natAbs ≤ B := by
    have hp : (u,v) ∈ S.product S := Finset.mem_product.mpr ⟨hu,hv⟩
    exact Finset.single_le_sum
      (f := fun p : (Fin n → ℤ) × (Fin n → ℤ) => (eval a p.2-eval a p.1).natAbs)
      (fun p _ => Nat.zero_le _) hp
  have hD : D = 0 := by
    by_cases hz0 : D=0
    · exact hz0
    · have hpos : 0 < D.natAbs := Int.natAbs_pos.mpr hz0
      have hh := Nat.le_of_dvd hpos hDN
      omega
  exact (sub_eq_zero.mp hD).symm

noncomputable def phase {M : ℕ} [NeZero M] (d w : ZMod M) : ℂ :=
  ZMod.stdAddChar (d*w)

@[simp] theorem phase_zero {M : ℕ} [NeZero M] (w : ZMod M) :
    phase 0 w = 1 := by simp [phase]

theorem phase_norm {M : ℕ} [NeZero M] (d w : ZMod M) : ‖phase d w‖ = 1 := by
  rw [phase, ZMod.stdAddChar_apply, Circle.norm_coe]

theorem phase_add {M : ℕ} [NeZero M] (a b w : ZMod M) :
    phase (a+b) w = phase a w*phase b w := by simp [phase, add_mul, AddChar.map_add_eq_mul]

theorem phase_conj {M : ℕ} [NeZero M] (a w : ZMod M) :
    (starRingEnd ℂ) (phase a w) = phase (-a) w := by
  have hn : phase a w ≠ 0 := by
    intro h
    simpa [h] using phase_norm a w
  apply mul_left_cancel₀ hn
  calc
    phase a w * (starRingEnd ℂ) (phase a w) = (1:ℂ) := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, phase_norm]
      norm_num
    _ = phase a w * phase (-a) w := by rw [← phase_add, add_neg_cancel, phase_zero]

/-- Pullback of finite Fourier orthogonality has no analytic hypothesis:
for the chosen finite test set the relevant equalities are unchanged. -/
theorem phase_orthogonal {M : ℕ} [NeZero M] (d : ZMod M) :
    (M : ℂ)⁻¹ * (∑ w : ZMod M, phase d w) = if d=0 then (1:ℂ) else 0 := by
  by_cases hd : d=0
  · subst d
    have hM : (M : ℂ) ≠ 0 := by exact_mod_cast (NeZero.ne M)
    simp [ZMod.card, hM]
  · have hn : AddChar.mulShift ZMod.stdAddChar d ≠ 0 := by
      intro he
      have hh := congrArg (fun c : AddChar (ZMod M) ℂ => c (1 : ZMod M)) he
      have h1 : ZMod.stdAddChar d = ZMod.stdAddChar (0 : ZMod M) := by
        simpa [AddChar.map_zero_eq_one] using hh
      exact hd (ZMod.injective_stdAddChar h1)
    have hsum : ∑ w : ZMod M, phase d w = 0 := by
      simpa [phase] using AddChar.sum_eq_zero_iff_ne_zero.mpr hn
    simp [hd, hsum]

theorem finite_fourier_word_test {n : ℕ} (S : Finset (Fin n → ℤ)) (k : ℕ) :
    ∃ (M : ℕ) (hM : NeZero M) (z : (Fin n → ℤ) →+ ZMod M),
      ∀ xs ys : List (Fin n → ℤ), xs.length ≤ k → ys.length ≤ k →
      (∀ x ∈ xs, x ∈ S) → (∀ y ∈ ys, y ∈ S) →
      letI := hM
      (M:ℂ)⁻¹ * (∑ w : ZMod M, phase (z xs.sum - z ys.sum) w) =
        if xs.sum = ys.sum then (1:ℂ) else 0 := by
  classical
  obtain ⟨M, hM, z, hz⟩ := finite_cyclic_separation n (shortSums S k)
  letI : NeZero M := ⟨hM.ne'⟩
  refine ⟨M, ‹NeZero M›, z, ?_⟩
  intro xs ys hx hy hxS hyS
  rw [phase_orthogonal]
  have hiff : z xs.sum = z ys.sum ↔ xs.sum = ys.sum :=
    ⟨hz (shortSums_mono S _ _ hx (sum_mem_shortSums S xs hxS))
      (shortSums_mono S _ _ hy (sum_mem_shortSums S ys hyS)), congrArg z⟩
  simp [sub_eq_zero, hiff]

#print axioms finite_separation
#print axioms preserves_word_collisions
#print axioms finite_cyclic_separation
#print axioms phase_orthogonal
#print axioms finite_fourier_word_test

end AffineCollision.FiniteProbe
