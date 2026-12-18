import SumProduct.AffineCollision.Shifts.Normalization

/-! Exact Laurent exponent matrices for the Shifts walk, in the input format
of Erdos52.Record.monomial_count. No fixed-difference or final ES estimate. -/

namespace AffineCollision.PhysicalShifts.Monomialization

open Row ArithmeticNormalization Qiu.FixedDifference
open scoped BigOperators

abbrev Axis (k : ℕ) := Fin (k+k) → ℤ
abbrev Vec (k : ℕ) := Fin (k+k) → ℚ

def evalAxis {k : ℕ} (a : Axis k) (v : Vec k) : ℚ := ∏ j, (v j)^(a j)

def indicator {k : ℕ} (j : Fin (k+k)) : Axis k := fun i => if i=j then 1 else 0

def left {k : ℕ} (i : Fin k) : Fin (k+k) := Fin.castAdd k i
def right {k : ℕ} (i : Fin k) : Fin (k+k) := Fin.natAdd k i

def pairAt {k : ℕ} (v : Vec k) (i : Fin k) : ℚ × ℚ :=
  (v (left i), v (right i))

def pairs {k : ℕ} (v : Vec k) : List (ℚ × ℚ) := List.ofFn (pairAt v)

def input {k : ℕ} (qs : List (ℚ × ℚ)) (h : qs.length = k) : Vec k :=
  Fin.addCases (fun j => (qs.get (j.cast h.symm)).1)
    (fun j => (qs.get (j.cast h.symm)).2)

theorem pairs_input {k : ℕ} (qs : List (ℚ × ℚ)) (h : qs.length = k) :
    pairs (input qs h) = qs := by
  subst k
  calc
    pairs (input qs rfl) = List.ofFn qs.get := by
      unfold pairs
      apply congrArg List.ofFn
      funext i
      apply Prod.ext
      · change input qs rfl (Fin.castAdd qs.length i) = _
        rw [input,Fin.addCases_left]
        rfl
      · change input qs rfl (Fin.natAdd qs.length i) = _
        rw [input,Fin.addCases_right]
        rfl
    _ = _ := List.ofFn_get qs

theorem eval_basis {k : ℕ} (j : Fin (k+k)) (v : Vec k) :
    evalAxis (indicator j) v = v j := by
  unfold evalAxis
  rw [Finset.prod_eq_single j]
  · simp [indicator]
  · intro i _ hi
    simp [indicator, hi]
  · simp

theorem eval_add {k : ℕ} (a b : Axis k) (v : Vec k) (hv : ∀ i, v i ≠ 0) :
    evalAxis (a+b) v = evalAxis a v * evalAxis b v := by
  simp [evalAxis,Pi.add_apply,zpow_add₀ (hv _),Finset.prod_mul_distrib]

theorem eval_div {k : ℕ} (a b : Axis k) (v : Vec k) (hv : ∀ i, v i ≠ 0) :
    evalAxis (a-b) v = evalAxis a v / evalAxis b v := by
  simp [evalAxis,Pi.sub_apply,zpow_sub₀ (hv _),Finset.prod_div_distrib]

theorem eval_neg {k : ℕ} (a : Axis k) (v : Vec k) :
    evalAxis (-a) v = (evalAxis a v)⁻¹ := by
  simp [evalAxis,Finset.prod_inv_distrib,zpow_neg]

theorem eval_pos {k : ℕ} (a : Axis k) (v : Vec k) (hv : ∀ i, 0 < v i) :
    0 < evalAxis a v := Finset.prod_pos fun i _ => zpow_pos (hv i) _

/-- Axis of the terminating gain, and each departing term's axis.
Values of physical points never enter this symbolic recursion. -/
def evolve {k : ℕ} (a : Axis k) : List (Fin k) → Axis k × List (Axis k)
  | [] => (a,[])
  | i::is =>
    let s := evolve (a + indicator (right i) - indicator (left i)) is
    (s.1,(a-indicator (left i))::s.2)

theorem evolve_length {k : ℕ} (a : Axis k) (is : List (Fin k)) :
    (evolve a is).2.length = is.length := by
  induction is generalizing a with
  | nil => rfl
  | cons i is ih => simp [evolve,ih]

theorem eval_evolve {k : ℕ} (v : Vec k) (hv : ∀ i, v i ≠ 0)
    (a : Axis k) (is : List (Fin k)) :
    evalAxis (evolve a is).1 v = endScale (evalAxis a v) (is.map (pairAt v)) ∧
    (evolve a is).2.map (fun b => evalAxis b v) =
      monTerms (evalAxis a v) (is.map (pairAt v)) := by
  induction is generalizing a with
  | nil => simp [evolve, endScale, monTerms]
  | cons i is ih =>
    let b := a + indicator (right i) - indicator (left i)
    have h := ih b
    have he : evalAxis b v = evalAxis a v * v (right i) / v (left i) := by
      simp only [b, eval_div _ _ _ hv, eval_add _ _ _ hv,eval_basis]
    rw [he] at h
    simpa [evolve, endScale, monTerms, eval_div _ _ _ hv, eval_basis,pairAt,b] using h

/-- The arithmetic output is ordered as the actual split list: the reversed
walk terms, then the starting gauge term. -/
def format (k : ℕ) : List (Axis k) :=
  let s := evolve (0 : Axis k) (List.finRange k)
  (s.2.reverse.map (fun a => a-s.1)) ++ [-s.1]

theorem format_length (k : ℕ) : (format k).length = k+1 := by
  simp [format,evolve_length]

def matrix (k : ℕ) (i : Fin (k+1)) : Axis k :=
  (format k).get (i.cast (format_length k).symm)

theorem matrix_list (k : ℕ) : List.ofFn (matrix k) = format k := by
  rw [List.ofFn_congr (format_length k).symm]
  calc
    _ = List.ofFn (format k).get := by
      apply congrArg List.ofFn
      funext i
      exact congrArg (format k).get (Fin.ext rfl)
    _ = _ := List.ofFn_get (format k)

theorem eval_matrix {k : ℕ} (v : Vec k) (hv : ∀ i, v i ≠ 0) :
    List.ofFn (fun j => evalAxis (matrix k j) v) =
      ((monTerms 1 (pairs v)).reverse.map (fun x => x/endScale 1 (pairs v))) ++
        [(endScale 1 (pairs v))⁻¹] := by
  have he := eval_evolve v hv (0 : Axis k) (List.finRange k)
  have he₀ : evalAxis (0 : Axis k) v = 1 := by simp [evalAxis]
  have hp : (List.finRange k).map (pairAt v) = pairs v := by
    simp only [pairs,List.finRange,List.map_ofFn]
    rfl
  rw [he₀,hp] at he
  change List.ofFn ((fun a => evalAxis a v) ∘ matrix k) = _
  rw [← List.map_ofFn,matrix_list]
  have hr := congrArg (fun xs : List ℚ => xs.reverse) he.2
  change ((evolve 0 (List.finRange k)).2.map (fun b => evalAxis b v)).reverse =
    (monTerms 1 (pairs v)).reverse at hr
  rw [← List.map_reverse] at hr
  have hr' : ((evolve 0 (List.finRange k)).2.reverse.map
      (fun a => evalAxis a v/endScale 1 (pairs v))) =
      (monTerms 1 (pairs v)).reverse.map (fun a => a/endScale 1 (pairs v)) := by
    have h := congrArg (List.map (fun x : ℚ => x/endScale 1 (pairs v))) hr
    change List.map (fun x : ℚ => x/endScale 1 (pairs v))
      (List.map (fun b => evalAxis b v) (evolve 0 (List.finRange k)).2.reverse) = _ at h
    simpa only [List.map_map,Function.comp_def] using h
  unfold format
  simp only [List.map_append, List.map_map, List.map_cons, List.map_nil, Function.comp_def,
    eval_div _ _ _ hv, eval_neg, he.1, hr']

theorem inputs_pos {k : ℕ} {qs : List (ℚ × ℚ)} (h : qs.length = k)
    (hp : ∀ p ∈ qs, 0 < p.1 ∧ 0 < p.2) : ∀ j, 0 < input qs h j := by
  intro j
  refine Fin.addCases ?_ ?_ j
  · intro i
    simpa only [input,Fin.addCases_left] using (hp _ (List.get_mem qs (i.cast h.symm))).1
  · intro i
    simpa only [input,Fin.addCases_right] using (hp _ (List.get_mem qs (i.cast h.symm))).2

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.pairs_input
#print axioms AffineCollision.PhysicalShifts.Monomialization.eval_matrix
