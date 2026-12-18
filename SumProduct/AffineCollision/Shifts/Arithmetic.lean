import SumProduct.AffineCollision.Shifts.MonomialEquation

/-! Source-exact boundary from the pinned single-block monomial-count declaration
to native physical Shifts. Arithmetic is consumed in its numeric format only. -/

namespace AffineCollision.PhysicalShifts.Monomialization

open Row ArithmeticNormalization Qiu.FixedDifference
open scoped BigOperators
open Filter

def NativePopular (Z : Finset ℚ) (N : ℕ) (θ : ℝ) (q : ℚ) : Prop :=
  0 < q ∧ (N:ℝ)^(-θ) * Z.card ≤ ((Z ∩ Z.image (q*·)).card : ℝ)

def NativeOneBlock (k J : ℕ) (θ ζ : ℝ) : Prop :=
  ∀ᶠ N : ℕ in atTop, ∀ Z : Finset ℚ, Z.Nonempty → (∀ z ∈ Z, 0 < z) → Z.card ≤ N^J →
    ∀ E : Finset (Vec k), (∀ x ∈ E, ∀ i, NativePopular Z N θ (x i)) →
      ∀ a : Fin (k+1) → Axis k, ∀ c : Fin (k+1) → ℚ,
        (∀ x ∈ E, NativeEquation c (fun j => evalAxis (a j) x)) →
          ((E.image (fun x j => evalAxis (a j) x)).card : ℝ) ≤
            (N:ℝ)^(2*((k+k:ℕ):ℝ)*θ+ζ)

theorem overlap_count_eq (Z : Finset ℚ) {q : ℚ} (hq : q ≠ 0) :
    (Z.filter fun z => z*q ∈ Z).card = (Z ∩ Z.image (q*·)).card := by
  have he : (Z.filter fun z => z*q ∈ Z).image (q*·) = Z ∩ Z.image (q*·) := by
    ext z
    constructor
    · intro hz
      obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hz
      obtain ⟨hx',hxZ⟩ := Finset.mem_filter.mp hx
      exact Finset.mem_inter.mpr ⟨by simpa [mul_comm] using hxZ,
        Finset.mem_image.mpr ⟨x,hx',rfl⟩⟩
    · intro hz
      obtain ⟨hZ,hI⟩ := Finset.mem_inter.mp hz
      obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hI
      exact Finset.mem_image.mpr ⟨x,Finset.mem_filter.mpr
        ⟨hx,by simpa [mul_comm] using hZ⟩,rfl⟩
  rw [← he, Finset.card_image_of_injective _ (fun x y h => mul_left_cancel₀ hq h)]

def inputTotal (k : ℕ) (qs : List (ℚ × ℚ)) : Vec k :=
  if h : qs.length = k then input qs h else fun _ => 1

theorem pairs_inputTotal {k : ℕ} (qs : List (ℚ × ℚ)) (h : qs.length = k) :
    pairs (inputTotal k qs) = qs := by simp [inputTotal,h,pairs_input qs h]

theorem inputTotal_marks {k : ℕ} (qs : List (ℚ × ℚ)) (h : qs.length = k)
    {Θ : ℚ → Prop} (hΘ : ∀ p ∈ qs, Θ p.1 ∧ Θ p.2) (j : Fin (k+k)) :
    Θ (inputTotal k qs j) := by
  rw [inputTotal,dite_eq_left h]
  refine Fin.addCases ?_ ?_ j
  · intro i
    simpa only [input,Fin.addCases_left] using (hΘ _ (List.get_mem qs (i.cast h.symm))).1
  · intro i
    simpa only [input,Fin.addCases_right] using (hΘ _ (List.get_mem qs (i.cast h.symm))).2

def decode {k : ℕ} (f : Fin (k+1) → ℚ) : List ℚ × ℚ :=
  let L := List.ofFn f
  let s := (L.drop k).headD 0
  (((L.take k).reverse.map fun x => x/s),s⁻¹)

theorem decode_eval {k : ℕ} (v : Vec k) (hv : ∀ i, 0 < v i) :
    decode (fun j => evalAxis (matrix k j) v) =
      (monTerms 1 (pairs v),endScale 1 (pairs v)) := by
  let U := monTerms 1 (pairs v)
  let T := endScale 1 (pairs v)
  have he : List.ofFn (fun j => evalAxis (matrix k j) v) =
      (U.reverse.map (fun x => x/T)) ++ [T⁻¹] := eval_matrix v (fun i => (hv i).ne')
  have hlen : (U.reverse.map (fun x => x/T)).length = k := by
    simp [U,monTerms_length,pairs]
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
  unfold decode
  rw [he]
  dsimp only []
  rw [List.drop_left' hlen,List.take_left' hlen]
  simp [List.map_reverse,List.map_map,Function.comp_def,div_inv_eq_mul,div_mul_cancel₀ _ hT,U,T]

/-- The exact numerical contract of the independent physical Shifts walk.
Kept separate to make the Laurent encoding replay independent of the row-law build. -/
def ExactArithmetic (B m : ℕ) : Prop :=
  ∀ᶠ N : ℕ in atTop, ∀ Z : Finset ℚ, Z.Nonempty → (∀ z ∈ Z, 0 < z) →
    Z.card ≤ N^(8*(B+2)*m+2) →
    ∃ cap : ℕ, (cap : ℝ) ≤ (N:ℝ)^(4*(B+2:ℕ)/100000+(1:ℝ)) ∧
      Row.OneBlockMonomialCap (B+2) ((2*N^(B+2))^(B+2)) cap
        (fun q => (N:ℝ)^(-(1:ℝ)/100000)*(Z.card : ℝ) ≤
          ((Z.filter fun z => z*q ∈ Z).card : ℝ))

theorem oneBlock_of_native (B m : ℕ)
    (native : NativeOneBlock (B+2) (8*(B+2)*m+2) (1/100000) 1) :
    ExactArithmetic B m := by
  let k := B+2
  filter_upwards [native] with N hn
  intro Z hZ hpos hsize
  let q : ℝ := (N:ℝ)^(4*(k:ℝ)/100000+1)
  have hq : 0 ≤ q := Real.rpow_nonneg (Nat.cast_nonneg _) _
  refine ⟨⌊q⌋₊, Nat.floor_le hq, ?_⟩
  intro T _hT hmarks C D hC hD δ hδ hEq
  let E := T.image (inputTotal k)
  let A (x : Vec k) (j : Fin (k+1)) := evalAxis (matrix k j) x
  have hm : ∀ x ∈ E, ∀ i, NativePopular Z N (1/100000) (x i) := by
    intro x hx
    obtain ⟨l,hl,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨hlen,hall⟩ := hmarks l hl
    have H (p : ℚ × ℚ) (hp : p ∈ l) :
        NativePopular Z N (1/100000) p.1 ∧ NativePopular Z N (1/100000) p.2 := by
      obtain ⟨hp0,hp1,hp2,hp3⟩ := hall p hp
      refine ⟨⟨hp0,?_⟩,⟨hp1,?_⟩⟩
      · rw [← overlap_count_eq Z hp0.ne',
          show -(1/100000:ℝ) = -(1:ℝ)/100000 by ring]
        exact hp2
      · rw [← overlap_count_eq Z hp1.ne',
          show -(1/100000:ℝ) = -(1:ℝ)/100000 by ring]
        exact hp3
    exact inputTotal_marks l hlen H
  have hEqE : ∀ x ∈ E, NativeEquation (coefficient k δ C D) (A x) := by
    intro x hx
    obtain ⟨l,hl,rfl⟩ := Finset.mem_image.mp hx
    have hlen := (hmarks l hl).1
    have hmem : inputTotal k l ∈ E := Finset.mem_image.mpr ⟨l,hl,rfl⟩
    apply native_equation (inputTotal k l) (fun i => (hm _ hmem i).1) δ hδ hC hD
    rw [pairs_inputTotal l hlen]
    exact hEq l hl
  have bound := hn Z hZ hpos hsize E hm (matrix k) (coefficient k δ C D) hEqE
  have hR : (T.image (fun l => (monTerms 1 l,endScale 1 l))) ⊆
      (E.image A).image decode := by
    intro x hx
    obtain ⟨l,hl,rfl⟩ := Finset.mem_image.mp hx
    let v := inputTotal k l
    have hv : v ∈ E := Finset.mem_image.mpr ⟨l,hl,rfl⟩
    apply Finset.mem_image.mpr
    refine ⟨A v, Finset.mem_image.mpr ⟨v,hv,rfl⟩, ?_⟩
    rw [show A v = (fun j => evalAxis (matrix k j) v) by rfl,decode_eval v (fun i => (hm v hv i).1)]
    rw [show pairs v = l from pairs_inputTotal l (hmarks l hl).1]
  have hcard := (Finset.card_le_card hR).trans (Finset.card_image_le)
  apply Nat.le_floor
  have hcast : ((T.image (fun l => (monTerms 1 l,endScale 1 l))).card : ℝ) ≤
      ((E.image A).card : ℝ) := by exact_mod_cast hcard
  apply hcast.trans
  convert bound using 1
  dsimp [q,k]
  congr 1
  push_cast
  ring

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.oneBlock_of_native
