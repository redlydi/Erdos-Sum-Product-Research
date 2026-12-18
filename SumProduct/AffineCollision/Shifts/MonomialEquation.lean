import SumProduct.AffineCollision.Shifts.Monomialization

/-! Translate positional split nondegeneracy to the finite-subset equation
used by the pinned v11 monomial count. -/

namespace AffineCollision.PhysicalShifts.Monomialization

open Row ArithmeticNormalization Qiu.FixedDifference
open scoped BigOperators

def NativeEquation {q : ℕ} (a x : Fin q → ℚ) : Prop :=
  (∀ i, a i ≠ 0) ∧ (∀ i, x i ≠ 0) ∧
  (∑ i, a i*x i = 1) ∧
  ∀ I : Finset (Fin q), I.Nonempty → I ≠ Finset.univ → ∑ i ∈ I, a i*x i ≠ 0

def masked : (n : ℕ) → (Fin n → ℚ) → (Fin n → Bool) → List ℚ × List ℚ
  | 0, _, _ => ([],[])
  | n+1, x, mask =>
    let P := masked n (fun i => x i.succ) (fun i => mask i.succ)
    if mask 0 then (x 0 :: P.1,P.2) else (P.1,x 0 :: P.2)

theorem masked_split (n : ℕ) (x : Fin n → ℚ) (mask : Fin n → Bool) :
    Split (List.ofFn x) (masked n x mask).1 (masked n x mask).2 := by
  induction n with
  | zero => simp [masked]; exact Split.nil
  | succ n ih =>
    rw [List.ofFn_succ]
    unfold masked
    cases h : mask 0
    · simpa only [h, Bool.false_eq_true, ite_false] using
        (Split.right (a := x 0) (ih (fun i => x i.succ) (fun i => mask i.succ)))
    · simpa only [h, ite_true] using
        (Split.left (a := x 0) (ih (fun i => x i.succ) (fun i => mask i.succ)))

theorem masked_sum (n : ℕ) (x : Fin n → ℚ) (mask : Fin n → Bool) :
    total (masked n x mask).1 = ∑ i, if mask i then x i else 0 := by
  induction n with
  | zero => simp [masked,total]
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    cases h : mask 0 <;> simp [masked,h,total,ih]

theorem masked_some (n : ℕ) (x : Fin n → ℚ) (mask : Fin n → Bool)
    (i : Fin n) (hi : mask i = true) : (masked n x mask).1 ≠ [] := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases h : mask 0
    · rw [show (masked (n+1) x mask).1 =
          (masked n (fun j => x j.succ) (fun j => mask j.succ)).1 by simp [masked,h]]
      cases i using Fin.cases with
      | zero => simp_all
      | succ i => exact ih _ _ i hi
    · simp [masked,h]

theorem total_ofFn (n : ℕ) (x : Fin n → ℚ) : total (List.ofFn x) = ∑ i, x i := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [List.ofFn_succ, Fin.sum_univ_succ]; simp [total,ih]

theorem equation_from_split {n : ℕ} (a x : Fin n → ℚ) (ha : ∀ i, a i ≠ 0)
    (hx : ∀ i, x i ≠ 0) (Y : List ℚ)
    (hY : List.ofFn (fun j => a j*x j) = Y)
    (hSum : total Y = 1)
    (hND : ∀ l r, Split ((-1 : ℚ)::Y) l r → total l = 0 → l = [] ∨ r = []) :
    NativeEquation a x := by
  refine ⟨ha,hx,?_,?_⟩
  · rw [← hY,total_ofFn] at hSum
    exact hSum
  · intro I hI _ hh
    let mask : Fin n → Bool := fun i => decide (i∈I)
    let f : Fin n → ℚ := fun j => a j*x j
    let P := masked n f mask
    have hs : Split (List.ofFn f) P.1 P.2 := masked_split n f mask
    rw [show List.ofFn f = Y from hY] at hs
    have hp : total P.1 = 0 := by
      rw [show P.1 = (masked n f mask).1 from rfl, masked_sum]
      simpa [f,mask,Finset.sum_filter] using hh
    obtain ⟨i,hi⟩ := hI
    have hn : P.1 ≠ [] := masked_some n f mask i (by simp [mask,hi])
    rcases hND P.1 ((-1 : ℚ)::P.2) (Split.right hs) hp with he | he
    · exact hn he
    · cases he

theorem stamp_length (δ : Bool → ℚ) (b : Bool) (xs : List ℚ) :
    (stamp δ b xs).length = xs.length := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih => simp [stamp,ih]

theorem monTerms_length (t : ℚ) (qs : List (ℚ × ℚ)) :
    (monTerms t qs).length = qs.length := by
  induction qs generalizing t with
  | nil => rfl
  | cons p qs ih => rcases p with ⟨u,v⟩; simp [monTerms,ih]

theorem stamp_encoded_rev (δ : Bool → ℚ) (b : Bool) (xs : List ℚ) :
    List.zipWith (·*·) (stamp δ b (List.replicate xs.length 1)).reverse xs.reverse =
      (stamp δ b xs).reverse := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.length_cons,List.replicate_succ,stamp,List.reverse_cons,mul_one]
    rw [List.zipWith_append (by simp [stamp_length]), ih]
    rfl

theorem zipWith_div (C D : ℚ) (a x : List ℚ) :
    List.zipWith (·*·) (a.map (fun q => q/C)) (x.map (fun q => q/D)) =
      (List.zipWith (·*·) a x).map (fun q => q/(C*D)) := by
  induction a generalizing x with
  | nil => rfl
  | cons a as ih =>
    cases x with
    | nil => rfl
    | cons x xs =>
      simp only [List.map_cons,List.zipWith_cons_cons,ih,List.cons.injEq,and_true]
      simp only [div_eq_mul_inv,mul_inv_rev]
      ring

def coeffList (k : ℕ) (δ : Bool → ℚ) (C D : ℚ) : List ℚ :=
  (((stamp δ false (List.replicate k 1)).reverse) ++ [C]).map (fun q => q/D)

theorem coeffList_length (k : ℕ) (δ : Bool → ℚ) (C D : ℚ) :
    (coeffList k δ C D).length = k+1 := by simp [coeffList,stamp_length]

def coefficient (k : ℕ) (δ : Bool → ℚ) (C D : ℚ) (i : Fin (k+1)) : ℚ :=
  (coeffList k δ C D).get (i.cast (coeffList_length k δ C D).symm)

theorem coefficient_list (k : ℕ) (δ : Bool → ℚ) (C D : ℚ) :
    List.ofFn (coefficient k δ C D) = coeffList k δ C D := by
  rw [List.ofFn_congr (coeffList_length k δ C D).symm]
  calc
    _ = List.ofFn (coeffList k δ C D).get := by
      apply congrArg List.ofFn
      funext i
      exact congrArg (coeffList k δ C D).get (Fin.ext rfl)
    _ = _ := List.ofFn_get _

theorem stampNonzero (δ : Bool → ℚ) (hδ : ∀ b, δ b ≠ 0)
    (b : Bool) (xs : List ℚ) (hx : ∀ x ∈ xs, x ≠ 0) :
    ∀ x ∈ stamp δ b xs, x ≠ 0 := by
  induction xs generalizing b with
  | nil => simp [stamp]
  | cons x xs ih =>
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact mul_ne_zero (hδ b) (hx _ (by simp))
    · exact ih (!b) (fun z hz => hx z (List.mem_cons_of_mem _ hz)) y hy

theorem coefficient_ne (k : ℕ) (δ : Bool → ℚ) (hδ : ∀ b, δ b ≠ 0)
    {C D : ℚ} (hC : C ≠ 0) (hD : D ≠ 0) (i : Fin (k+1)) :
    coefficient k δ C D i ≠ 0 := by
  have hm : coefficient k δ C D i ∈ coeffList k δ C D := List.get_mem _ _
  unfold coeffList at hm
  obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
  rw [← he]
  apply div_ne_zero _ hD
  rcases List.mem_append.mp hy with h | h
  · apply stampNonzero δ hδ false (List.replicate k 1) (fun z hz => by
      obtain rfl := List.eq_of_mem_replicate hz
      exact one_ne_zero) y
    simpa using h
  · have heq : y = C := List.mem_singleton.mp h
    simpa [heq] using hC

theorem zipWith_ofFn_mul {k : ℕ} (a x : Fin k → ℚ) :
    List.ofFn (fun j => a j*x j) = List.zipWith (·*·) (List.ofFn a) (List.ofFn x) := by
  induction k with
  | zero => rfl
  | succ k ih => simp [List.ofFn_succ,ih]

/-- The selected fixed integer axes and fixed rational coefficients produce
exactly the divided positional relation for each actual input tuple. -/
theorem native_equation {k : ℕ} (v : Vec k) (hv : ∀ i, 0 < v i)
    (δ : Bool → ℚ) (hδ : ∀ b, δ b ≠ 0) {C D : ℚ} (hC : 0 < C) (hD : 0 < D)
    (H : let rs := stamp δ false (monTerms 1 (pairs v))
      total (rs.reverse ++ [C]) = D * endScale 1 (pairs v) ∧
      ∀ a b, Split ((-(D * endScale 1 (pairs v))) :: (rs.reverse ++ [C])) a b →
        total a = 0 → a = [] ∨ b = []) :
    NativeEquation (coefficient k δ C D) (fun i => evalAxis (matrix k i) v) := by
  let X := monTerms 1 (pairs v)
  let T := endScale 1 (pairs v)
  let A := (stamp δ false (List.replicate k 1)).reverse
  have hlen : X.length = k := by simp [X,monTerms_length,pairs]
  have hT : T ≠ 0 := by
    have h := eval_evolve v (fun i => (hv i).ne') (0:Axis k) (List.finRange k)
    have h₀ : evalAxis (0:Axis k) v = 1 := by simp [evalAxis]
    have hp : (List.finRange k).map (pairAt v) = pairs v := by
      simp only [pairs,List.finRange,List.map_ofFn]
      rfl
    rw [h₀,hp] at h
    change endScale 1 (pairs v) ≠ 0
    rw [← h.1]
    exact (eval_pos _ v hv).ne'
  let Y := ((stamp δ false X).reverse ++ [C]).map (fun x => x/(D*T))
  have hz : List.ofFn (fun i => coefficient k δ C D i * evalAxis (matrix k i) v) = Y := by
    rw [zipWith_ofFn_mul,coefficient_list,eval_matrix v (fun i => (hv i).ne')]
    change List.zipWith (·*·) ((A ++ [C]).map (fun q => q/D))
      ((X.reverse.map (fun x => x/T)) ++ [T⁻¹]) = Y
    have hmap : X.reverse.map (fun x => x/T) ++ [T⁻¹] =
        (X.reverse ++ [1]).map (fun x => x/T) := by simp [one_div]
    rw [hmap,zipWith_div,List.zipWith_append (by simp [A,stamp_length,hlen])]
    have hc : List.zipWith (·*·) A X.reverse = (stamp δ false X).reverse := by
      rw [← stamp_encoded_rev δ false X, hlen]
    simp [hc,Y]
  obtain ⟨he,hnd⟩ := normalize_nondegenerate (mul_ne_zero hD.ne' hT) H.1 H.2
  exact equation_from_split _ _ (coefficient_ne k δ hδ hC.ne' hD.ne')
    (fun i => (eval_pos (matrix k i) v hv).ne') Y hz he hnd

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.masked_split
#print axioms AffineCollision.PhysicalShifts.Monomialization.native_equation
