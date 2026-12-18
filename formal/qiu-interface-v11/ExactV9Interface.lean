import V9
import Lean

/-!
Arithmetic-only, pinned to Qiu v11 (commit 67a22bf6cdb6f6bd178eb767e6d0948750d474d6).
No import of the Answer/Review modules and no use of either final Estimate
or the integer sum–product bound. The upstream files may contain separately
declared conditional reduction theorems.
The proof terms below instantiate the exact auxiliary declarations only.
-/

open scoped BigOperators Classical
open Erdos52 Erdos52.Path Erdos52.Record

namespace Dot3AC.QiuV11

theorem monomialCount (gp : Erdos52.CommonPrimeSupportGeneralPosition) (l : List ℕ) (t J : ℕ) {θ ζ : ℝ} (ht : 0 ≤ θ) (hzeta : 0 < ζ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ Z : Finset ℚ, Z.Nonempty → Positive Z → Z.card ≤ n^J →
      ∀ (E : Finset (Vec t)) (z : Vec t), (∀ j, 0 < z j) →
      (∀ x ∈ E, ∀ j, mulOverlap Z n θ (x j/z j)) →
      ∀ (a : Powers t l) (P : Data l → Prop), Equations l P →
      (∀ x ∈ E, P (eval l a x)) →
      ((E.image (eval l a)).card:ℝ) ≤ (n:ℝ)^(2*t*θ+ζ) :=
  Erdos52.Record.monomial_count gp l t J ht hzeta

/-- The extra constant column is 1 and carries the arbitrary rational target. -/
def congruenceCoefficients {t : ℕ} (ε : Fin t → ℚ) (y : ℚ) :
    Erdos52.Congruence.Col t → ℚ
  | none => -y
  | some i => ε i

lemma congruenceCoefficients_signed {t : ℕ} (ε : Fin t → ℚ) (y : ℚ)
    (hε : ∀ i, ε i = 1 ∨ ε i = -1) :
    Erdos52.Congruence.Signed (congruenceCoefficients ε y) := hε

lemma congruenceCoefficients_expression {t : ℕ} (ε : Fin t → ℚ) (y : ℚ) (x : Vec t) :
    Erdos52.Congruence.expression (congruenceCoefficients ε y) x =
      (∑ i, ε i * x i) - y := by
  rw [Erdos52.Congruence.expression, Fintype.sum_option]
  simp only [congruenceCoefficients,Erdos52.Congruence.col,mul_one]
  ring

/-- The paper's heavy specified success set implies the exact formal score;
no lower bound on individual weights other than their positivity is used. -/
lemma score_ge_of_success_subset {t : ℕ} (P : Erdos52.Congruence.Moduli)
    (u : Erdos52.Congruence.Col t → ℚ) (x : Vec t) (Q : Finset ℕ) (c : ℝ)
    (hQ : Q ⊆ P.places)
    (hweight : c * P.total ≤ ∑ q ∈ Q, P.wt q)
    (hs : ∀ q ∈ Q, Erdos52.Congruence.Success q (P.digits q) u x) :
    c ≤ P.score u x := by
  classical
  let f (q : ℕ) : ℝ :=
    if Erdos52.Congruence.Success q (P.digits q) u x then P.wt q / P.total else 0
  change c ≤ ∑ q ∈ P.places, f q
  have he : (∑ q ∈ Q, f q) = (∑ q ∈ Q, P.wt q) / P.total := by
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun q hq => ite_eq_left (hs q hq)
  calc
    c ≤ ∑ q ∈ Q, f q := by rw [he]; exact (le_div_iff₀ P.total_pos).2 hweight
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hQ fun q hq _ => by
      unfold f
      split_ifs
      · exact div_nonneg (P.wt_pos q hq).le P.total_pos.le
      · exact le_rfl


/-- The arithmetic cardinality bound in the paper's signed-target, weighted-
success-set form. The exponent is the natural floor `t / 2`. -/
theorem signedWeightedCongruenceCount (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (hl : Erdos52.Congruence.LaurentCancellation) (t J : ℕ) (θ ζ C c : ℝ)
    (ht : 0 ≤ θ) (hζ : 0 < ζ) (hC : 0 < C) (hc : 0 < c) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀, ∀ Z : Finset ℚ, Z.Nonempty → Positive Z → Z.card ≤ n^J →
      ∀ N : ℕ, 1 ≤ N → ∀ E : Finset (Vec t), (∀ j, (E.image fun x => x j).card ≤ N) →
      ∀ z : Vec t, (∀ j, 0 < z j) → (∀ x ∈ E, ∀ j, mulOverlap Z n θ (x j / z j)) →
      ∀ (P : Erdos52.Congruence.Moduli) (ε : Fin t → ℚ) (y : ℚ),
      (∀ j, ε j = 1 ∨ ε j = -1) →
      (∀ x ∈ E, P.Bounded C x ∧ ∃ Q : Finset ℕ, Q ⊆ P.places ∧
        c * P.total ≤ (∑ q ∈ Q, P.wt q) ∧
        ∀ q ∈ Q, (∀ j, Erdos52.Congruence.LocalUnit q (x j)) ∧
          Erdos52.Congruence.Precise q (P.digits q) ((∑ j, ε j * x j) - y)) →
      (E.card : ℝ) ≤ (N : ℝ) ^ (t / 2 : ℕ) * (n : ℝ) ^ (2*t*θ+ζ) := by
  obtain ⟨n₀,h₀⟩ := Erdos52.Congruence.simultaneous_of_laurent gp hl t J θ ζ C c ht hζ hC hc
  refine ⟨n₀,?_⟩
  intro n hn Z hZ hpos hsize N hN E hE z hz hpop P ε y hε hrows
  apply h₀ n hn Z hZ hpos hsize N hN E hE z hz hpop P (congruenceCoefficients ε y)
    (congruenceCoefficients_signed ε y hε)
  intro x hx
  obtain ⟨hbound,Q,hQ,hweight,hs⟩ := hrows x hx
  refine ⟨hbound,score_ge_of_success_subset P (congruenceCoefficients ε y) x Q c hQ hweight ?_⟩
  intro q hq
  have hh := hs q hq
  unfold Erdos52.Congruence.Success
  rw [congruenceCoefficients_expression]
  exact hh

#print axioms monomialCount
#print axioms signedWeightedCongruenceCount

end Dot3AC.QiuV11


/-! One fixed nondegenerate record, with its finite tuple outputs and
arbitrary signed integer monomial exponents. -/

open scoped BigOperators Classical
open Erdos52 Erdos52.Path Erdos52.Record

namespace Dot3AC.QiuV11

theorem oneRecordCount (gp : Erdos52.CommonPrimeSupportGeneralPosition) (k t J : ℕ) {θ ζ : ℝ} (hk : 1 ≤ k)
    (ht : 0 ≤ θ) (hzeta : 0 < ζ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ Z : Finset ℚ, Z.Nonempty → Positive Z → Z.card ≤ n^J →
      ∀ (E : Finset (Vec t)) (z : Vec t), (∀ j, 0 < z j) →
      (∀ x ∈ E, ∀ j, mulOverlap Z n θ (x j/z j)) →
      ∀ (A : Fin k → Fin t → ℤ) (c : Vec k),
      (∀ x ∈ E, Erdos52.IsNonDegenerate c (fun j => monomial (A j) x)) →
      ((E.image (fun x j => monomial (A j) x)).card:ℝ) ≤ (n:ℝ)^(2*t*θ+ζ) := by
  classical
  obtain ⟨N,hN⟩ := monomialCount gp [k] t J ht hzeta
  refine ⟨N,?_⟩
  intro n hn Z hZ hpos hsize E z hz hpop A c hnd
  let a : Powers t [k] := (A, ())
  let P : Data [k] → Prop := fun u => Erdos52.IsNonDegenerate c u.1
  have heq : Equations [k] P := by
    change 1 ≤ k ∧ (∃ b : Vec k, ∀ u : Vec k, ∀ q : Unit,
      P (u,q) → Erdos52.IsNonDegenerate b u) ∧ (∀ _ : Vec k, True)
    exact ⟨hk,⟨c, fun _ _ h => h⟩,fun _ => trivial⟩
  have hb := hN n hn Z hZ hpos hsize E z hz hpop a P heq (by
    intro x hx
    change Erdos52.IsNonDegenerate c (fun j => monomial (A j) x)
    exact hnd x hx)
  have he : E.image (fun x j => monomial (A j) x) =
      (E.image (eval [k] a)).image (fun u => u.1) := by
    rw [Finset.image_image]
    rfl
  rw [he]
  have hcard : ((Finset.image (fun (u : Data [k]) => u.1) (E.image (eval [k] a))).card : ℝ)
      ≤ ((E.image (eval [k] a)).card : ℝ) :=
    Nat.cast_le.mpr Finset.card_image_le
  exact hcard.trans hb

#print axioms oneRecordCount

end Dot3AC.QiuV11


open Lean Elab Command

namespace Dot3AC.QiuCheck
private def forbidden (n : Name) : Bool :=
  n.toString.startsWith "Erdos52." &&
    match n with
    | .str _ basename =>
      ["IntegerSumProduct", "integer_sum_product", "sum_product_", "erdos_52", "conditional_sum_product",
        "intersection_of_extraction", "fixed_difference_of_correlated",
        "IntersectionEstimate", "FixedDifferenceEstimate"].any (fun stem => basename.startsWith stem)
    | _ => false

private def scan (env : Environment) (root : Name) : CommandElabM Nat := do
  let mut seen : NameSet := ({} : NameSet).insert root
  let mut todo : Array Name := #[root]
  let mut i : Nat := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if forbidden n then
      throwError "forbidden sum–product / final Estimate dependency {n}"
    let some ci := env.checked.get.find? n | throwError "missing declaration {n}"
    match ci with
    | .axiomInfo _ =>
      unless n == `propext || n == `Classical.choice || n == `Quot.sound do
        throwError "nonstandard axiom {n}"
    | _ => pure ()
    let (seen', todo') := ci.getUsedConstantsAsSet.foldl (fun (seen, todo) c =>
      if seen.contains c then (seen, todo) else (seen.insert c, todo.push c)) (seen, todo)
    seen := seen'
    todo := todo'
  return todo.size

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  if env.header.moduleNames.contains `Answer || env.header.moduleNames.contains `Review then
    throwError "unexpected Answer/Review module"
  for root in [`Dot3AC.QiuV11.monomialCount, `Dot3AC.QiuV11.oneRecordCount,
      `Dot3AC.QiuV11.signedWeightedCongruenceCount] do
    let axioms ← Lean.collectAxioms root
    for a in axioms do
      unless a == `propext || a == `Classical.choice || a == `Quot.sound do
        throwError "nonstandard axiom {a}"
    let count ← scan env root
    logInfo m!"{root}: {count} transitive constants; no final Estimate/ES dependencies or nonstandard axioms"

end Dot3AC.QiuCheck

