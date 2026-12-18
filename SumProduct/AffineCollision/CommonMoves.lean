import SumProduct.AffineCollision.CommonMovesPath

open scoped BigOperators
namespace AffineCollision
namespace CommonMoves

variable {ι W G : Type*} [Fintype ι] [Fintype W] [DecidableEq W]
  [AddCommGroup G] [DecidableEq G]

noncomputable def endpoint (place : W → G) (v : ι → G) {m : ℕ}
    (a : W ⊕ W) (b : W) (u v' : Words ι m) : ℝ :=
  if oriented v a u = oriented v a v' + (place b - loc place a) then 1 else 0

lemma hit_le_endpoints (place : W → G) (inj : Function.Injective place) (v : ι → G)
    {m : ℕ} (a : W ⊕ W) (u v' : Words ι m) :
    hit (run (boardMove place v) u v' a) ≤ ∑ b, endpoint place v a b u v' := by
  classical
  have hn (b : W) : 0 ≤ endpoint place v a b u v' := by
    unfold endpoint; split_ifs <;> norm_num
  cases h : run (boardMove place v) u v' a with
  | none => exact Finset.sum_nonneg fun b _ => hn b
  | some y =>
    let b : W := Sum.elim id id y
    have hl : place b = loc place y := by cases y <;> rfl
    have hloc := (run_sound place inj v u v' a y h).2
    have hh : oriented v a u = oriented v a v' + (place b - loc place a) := by
      rw [hl,hloc]; abel
    change 1 ≤ _
    calc
      1 = endpoint place v a b u v' := by simp [endpoint,hh]
      _ ≤ _ := Finset.single_le_sum (f := fun b => endpoint place v a b u v')
        (fun z hz => hn z) (Finset.mem_univ b)

lemma iter_le_card_collision (place : W → G) (inj : Function.Injective place)
    (v : ι → G) (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (m : ℕ) (a : W ⊕ W) :
    iter (transition w (boardMove place v)) (2*m) a ≤
      (Fintype.card W:ℝ)*pairMatch (wt w (k := m)) (wordVal v) (wordVal v) := by
  classical
  rw [iter_eq_runs]
  calc
    _ ≤ ∑ u : Words ι m, ∑ v' : Words ι m,
      wt w u * wt w v' * ∑ b, endpoint place v a b u v' := by
      apply Finset.sum_le_sum
      intro u hu
      apply Finset.sum_le_sum
      intro v' hv
      exact mul_le_mul_of_nonneg_left (hit_le_endpoints place inj v a u v')
        (mul_nonneg (wt_nonneg hw u) (wt_nonneg hw v'))
    _ = ∑ b, pairMatch (wt w (k := m)) (oriented v a)
        (fun v' => oriented v a v' + (place b - loc place a)) := by
      simp_rw [Finset.mul_sum]
      rw [show (∑ u : Words ι m, ∑ v' : Words ι m, ∑ b : W,
          wt w u * wt w v' * endpoint place v a b u v') =
          ∑ b : W, ∑ u : Words ι m, ∑ v' : Words ι m,
            wt w u * wt w v' * endpoint place v a b u v' from calc
        _ = ∑ u : Words ι m, ∑ b : W, ∑ v' : Words ι m,
              wt w u * wt w v' * endpoint place v a b u v' :=
          Finset.sum_congr rfl fun _ _ => Finset.sum_comm
        _ = _ := Finset.sum_comm]
      simp only [endpoint,pairMatch,mul_ite,mul_one,mul_zero]
    _ ≤ ∑ b : W, pairMatch (wt w (k := m)) (oriented v a) (oriented v a) := by
      exact Finset.sum_le_sum fun b _ =>
        translated_match_le _ (wt_nonneg hw) _ (place b-loc place a)
    _ = _ := by
      have hh : pairMatch (wt w (k := m)) (oriented v a) (oriented v a) =
          pairMatch (wt w (k := m)) (wordVal v) (wordVal v) := by
        cases h : isLeft a <;> simp [pairMatch, oriented,h]
      simp [hh,nsmul_eq_mul]

noncomputable def returns (place : W → G) (v : ι → G) (i : ι) : ℝ := by
  classical
  exact ∑ a : W, if ∃ b : W, place b = place a + v i then 1 else 0

lemma degrees (place : W → G) (inj : Function.Injective place)
    (v : ι → G) (w : ι → ℝ) :
    (∑ a : W ⊕ W, ∑ b : W ⊕ W, transition w (boardMove place v) a b) =
      2 * ∑ i, w i * returns place v i := by
  classical
  let T := transition w (boardMove place v)
  have hz₁ (a b : W) : T (.inl a) (.inl b) = 0 := by
    simp [T,transition,boardMove_left_left]
  have hz₂ (a b : W) : T (.inr a) (.inr b) = 0 := by
    simp [T,transition,boardMove_right_right]
  have hs (a b : W) : T (.inr a) (.inl b) = T (.inl b) (.inr a) :=
    board_symm place inj v w _ _
  have hone (a : W) : ∑ b : W, T (.inl a) (.inr b) =
      ∑ i, w i * (if ∃ b : W, place b = place a + v i then 1 else 0) := by
    unfold T transition
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [boardMove_left_right place inj]
    by_cases h : ∃ b : W, place b = place a + v i
    · obtain ⟨b,hb⟩ := h
      have hiff (y : W) : place y = place a + v i ↔ y = b :=
        ⟨fun he => inj (he.trans hb.symm), fun he => he.symm ▸ hb⟩
      simp [hiff]
    · have hfalse (b : W) : place b ≠ place a + v i := fun hb => h ⟨b,hb⟩
      simp [hfalse]
  change (∑ a, ∑ b, T a b) = _
  simp only [Fintype.sum_sum_type,hz₁,hz₂,Finset.sum_const_zero,add_zero,zero_add]
  simp_rw [hs]
  rw [Finset.sum_comm (s := (Finset.univ : Finset W))
    (f := fun a b => T (.inl b) (.inr a))]
  simp_rw [hone]
  rw [Finset.sum_comm]
  unfold returns
  simp_rw [Finset.mul_sum]
  ring_nf
  simp_rw [Finset.sum_mul]

/-- Common finite return overlap forces the original physical address
collision probability lower bound. No spectral theorem is imported. -/
theorem common_moves_lower [Nonempty W] (place : W → G) (inj : Function.Injective place)
    (v : ι → G) (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (ht : ∑ i, w i = 1)
    (p : ℝ) (hp : 0 ≤ p) (hret : ∀ i, p*(Fintype.card W:ℝ) ≤ returns place v i)
    (m : ℕ) :
    p^(2*m) ≤ (Fintype.card W:ℝ)*pairMatch (wt w (k := m)) (wordVal v) (wordVal v) := by
  classical
  let T := transition w (boardMove place v)
  have hs := board_symm place inj v w
  have hdeg : p*(Fintype.card (W ⊕ W):ℝ) ≤ ∑ a, ∑ b, T a b := by
    dsimp [T]
    rw [degrees place inj, Fintype.card_sum, Nat.cast_add]
    calc p*((Fintype.card W:ℝ) + (Fintype.card W:ℝ)) =
        2*(p*(Fintype.card W:ℝ)) := by ring
      _ = 2*(∑ i, w i*(p*(Fintype.card W:ℝ))) := by rw [← Finset.sum_mul,ht,one_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hret i) (hw i)) (by norm_num)
  have hlo := evenMass_lower T hs p hp hdeg m
  have hup : evenMass T m ≤ (Fintype.card (W ⊕ W):ℝ)*
      ((Fintype.card W:ℝ)*pairMatch (wt w (k := m)) (wordVal v) (wordVal v)) := by
    unfold evenMass
    rw [iter_shift T hs m m, show m+m = 2*m by omega]
    simp only [dot,iter,one_mul]
    calc _ ≤ ∑ a : W ⊕ W, (Fintype.card W:ℝ)*
        pairMatch (wt w (k := m)) (wordVal v) (wordVal v) :=
      Finset.sum_le_sum fun a _ => iter_le_card_collision place inj v w hw m a
      _ = _ := by simp [nsmul_eq_mul]
  have hcard : (0:ℝ) < (Fintype.card (W ⊕ W):ℝ) := by
    exact_mod_cast (Fintype.card_pos : 0 < Fintype.card (W ⊕ W))
  apply le_of_mul_le_mul_left _ hcard
  simpa only [mul_comm (Fintype.card (W ⊕ W):ℝ) (p^(2*m))] using hlo.trans hup

#print axioms common_moves_lower

end CommonMoves
end AffineCollision

