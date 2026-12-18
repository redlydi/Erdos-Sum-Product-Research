import SumProduct.AffineCollision.Slopes.NativeFiber
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-! Exact finite-character realization of the lower moment needed inside
every native arithmetic quotient fiber. Nat powers and the recursive
signed word are the native congruence format; no padding or label clipping
appears in this identity. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical ComplexConjugate
open Erdos52 Erdos52.Refine

noncomputable section

variable {G : Type*} [AddCommGroup G]

/-- Character space need not support a character on all of ℚ². A finite
probe separates bounded sums of tags in the actual finite input. -/
def wordValue (g : ℚ → G) : (k : ℕ) → Word k → G
  | 0, u => g u
  | k+1, (u,v) => wordValue g k u - wordValue g k v

def signedLists : (k : ℕ) → Word k → List ℚ × List ℚ
  | 0, u => ([u],[])
  | k+1, (u,v) =>
    let a := signedLists k u
    let b := signedLists k v
    (a.1 ++ b.2, a.2 ++ b.1)

theorem wordValue_eq_lists (g : ℚ → G) :
    ∀ k (w : Word k), wordValue g k w =
      ((signedLists k w).1.map g).sum - ((signedLists k w).2.map g).sum := by
  intro k
  induction k with
  | zero =>
    intro w
    change g w = ([g w] : List G).sum - ([] : List G).sum
    simp
  | succ k ih =>
    rintro ⟨u,v⟩
    simp only [wordValue, signedLists, List.map_append, List.sum_append, ih]
    abel

theorem signedLists_balance : ∀ k (w : Word (k+1)),
    (signedLists (k+1) w).1.length = 2^k ∧ (signedLists (k+1) w).2.length = 2^k := by
  intro k
  induction k with
  | zero =>
    rintro ⟨u,v⟩
    change [u].length = 1 ∧ [v].length = 1
    exact ⟨rfl,rfl⟩
  | succ k ih =>
    rintro ⟨u,v⟩
    have hu := ih u
    have hv := ih v
    simp [signedLists, hu.1, hu.2, hv.1, hv.2, pow_succ, Nat.mul_two]

theorem signedLists_mem (U : Finset ℚ) : ∀ k (w : Word k), w ∈ tuples U k →
    (∀ x ∈ (signedLists k w).1, x ∈ U) ∧ (∀ x ∈ (signedLists k w).2, x ∈ U) := by
  intro k
  induction k with
  | zero =>
    intro w hw
    change w ∈ U at hw
    change (∀ x ∈ [w], x ∈ U) ∧ (∀ x ∈ ([] : List ℚ), x ∈ U)
    exact ⟨fun x hx => (List.mem_singleton.mp hx).symm ▸ hw,
      fun x hx => (List.not_mem_nil hx).elim⟩
  | succ k ih =>
    rintro ⟨u,v⟩ hw
    change (u,v) ∈ tuples U k ×ˢ tuples U k at hw
    obtain ⟨hu,hv⟩ := mem_product.mp hw
    obtain ⟨hut,huf⟩ := ih u hu
    obtain ⟨hvt,hvf⟩ := ih v hv
    constructor
    · intro x hx
      rcases List.mem_append.mp hx with hx|hx
      · exact hut x hx
      · exact hvf x hx
    · intro x hx
      rcases List.mem_append.mp hx with hx|hx
      · exact huf x hx
      · exact hvt x hx

theorem wordValue_plane (Δ : ℚ → Plane) :
    ∀ k (w : Word k), wordValue Δ k w = planarSigned Δ k w := by
  intro k
  induction k with
  | zero => intro w; exact (planarSigned_zero Δ w).symm
  | succ k ih =>
    rintro ⟨u,v⟩
    rw [wordValue, planarSigned_succ, ih, ih]

theorem planarZero_test_of_short_lists (g : ℚ → G)
    (test : G → ℂ) (U : Finset ℚ) (Δ : ℚ → Plane) (k : ℕ)
    (htest : ∀ l r : List ℚ, l.length ≤ 2^k → r.length ≤ 2^k →
      (∀ x ∈ l, x ∈ U) → (∀ x ∈ r, x ∈ U) →
      test ((l.map g).sum - (r.map g).sum) =
        if (l.map Δ).sum = (r.map Δ).sum then 1 else 0) :
    ∀ w ∈ tuples U (k+1),
      test (wordValue g (k+1) w) =
        if planarSigned Δ (k+1) w = 0 then 1 else 0 := by
  intro w hw
  obtain ⟨hp,hn⟩ := signedLists_mem U (k+1) w hw
  have hb := signedLists_balance k w
  simpa only [← wordValue_plane, wordValue_eq_lists g, wordValue_eq_lists Δ, sub_eq_zero] using
    htest _ _ hb.1.le hb.2.le hp hn

def characterSum (χ : G → ℂ) (U : Finset ℚ) (g : ℚ → G) : ℂ :=
  ∑ r ∈ U, χ (g r)

def signedCharacterSum (χ : G → ℂ) (U : Finset ℚ) (g : ℚ → G) (k : ℕ) : ℂ :=
  ∑ w ∈ tuples U k, χ (wordValue g k w)

@[simp] theorem signedCharacterSum_zero (χ : G → ℂ) (U : Finset ℚ) (g : ℚ → G) :
    signedCharacterSum χ U g 0 = characterSum χ U g := by
  rfl

theorem signedCharacterSum_succ (χ : G → ℂ)
    (hχ : ∀ x y, χ (x - y) = χ x * conj (χ y))
    (U : Finset ℚ) (g : ℚ → G) (k : ℕ) :
    signedCharacterSum χ U g (k+1) =
      signedCharacterSum χ U g k * conj (signedCharacterSum χ U g k) := by
  rw [signedCharacterSum, signedCharacterSum]
  change ∑ w ∈ tuples U k ×ˢ tuples U k, χ (wordValue g (k+1) w) = _
  rw [sum_product, map_sum, sum_mul]
  apply sum_congr rfl
  intro u hu
  rw [mul_sum]
  exact sum_congr rfl fun v _ => hχ _ _

theorem signedCharacterSum_even_power (χ : G → ℂ)
    (hχ : ∀ x y, χ (x - y) = χ x * conj (χ y))
    (U : Finset ℚ) (g : ℚ → G) (k : ℕ) :
    signedCharacterSum χ U g (k+1) = ((‖characterSum χ U g‖ ^ (2^(k+1)) : ℝ) : ℂ) := by
  induction k with
  | zero =>
    rw [signedCharacterSum_succ χ hχ, signedCharacterSum_zero, Complex.mul_conj,
      Complex.normSq_eq_norm_sq]
    rfl
  | succ k ih =>
    rw [signedCharacterSum_succ χ hχ, ih, Complex.conj_ofReal, ← Complex.ofReal_mul,
      pow_succ (2:ℕ) (k+1), pow_mul, pow_two]

variable {Ω : Type*} [Fintype Ω]

/-- The orthogonality premise is required only on the actual bounded words
on the selected labels. This matches the physical finite cyclic probe. -/
theorem finite_sum_exact_planar (χ : Ω → G → ℂ)
    (μ : Ω → ℝ)
    (hχ : ∀ a x y, χ a (x - y) = χ a x * conj (χ a y))
    (g : ℚ → G) (U : Finset ℚ) (Δ : ℚ → Plane) (k : ℕ)
    (horth : ∀ w ∈ tuples U (k+1),
      ∑ a, (μ a : ℂ) * χ a (wordValue g (k+1) w) =
        if planarSigned Δ (k+1) w = 0 then 1 else 0) :
    ∑ a, μ a * ‖characterSum (χ a) U g‖^(2^(k+1)) =
      ((planarZero Δ U (k+1)).card : ℝ) := by
  apply Complex.ofReal_injective
  have hc (a : Ω) :
      ((μ a * ‖characterSum (χ a) U g‖^(2^(k+1)) : ℝ) : ℂ) =
        (μ a : ℂ) * signedCharacterSum (χ a) U g (k+1) := by
    rw [Complex.ofReal_mul, signedCharacterSum_even_power (χ a) (hχ a) U g k]
  rw [Complex.ofReal_sum]
  simp_rw [hc]
  unfold signedCharacterSum
  simp_rw [mul_sum]
  rw [sum_comm]
  calc
    _ = ∑ w ∈ tuples U (k+1), if planarSigned Δ (k+1) w = 0 then (1:ℂ) else 0 :=
      sum_congr rfl horth
    _ = _ := by simp [planarZero]

/-- A common probability and a bounded reference density transfer the
individual real biases to all exact genuine planar subsets. -/
theorem lowerPlanarMoment_of_finiteSpectrum (χ : Ω → G → ℂ)
    (μ ν : Ω → ℝ) (g : ℚ → G) (Δ : ℚ → Plane) (E : Finset ℚ) (n k J : ℕ) (η : ℝ)
    (hν : ∀ a, 0 ≤ ν a) (hνsum : ∑ a, ν a = 1)
    (hden : ∀ a, ν a ≤ (n:ℝ)^J * μ a)
    (hχ : ∀ a x y, χ a (x - y) = χ a x * conj (χ a y))
    (horth : ∀ w ∈ tuples E (k+1),
      ∑ a, (μ a : ℂ) * χ a (wordValue g (k+1) w) =
        if planarSigned Δ (k+1) w = 0 then 1 else 0)
    (hb : ∀ r ∈ E, (n:ℝ)^(-η) ≤ ∑ a, ν a * (χ a (g r)).re) :
    LowerPlanarMoment Δ E n k J η := by
  intro U hU
  have htup (i : ℕ) : tuples U i ⊆ tuples E i := by
    induction i with
    | zero => exact hU
    | succ i ih =>
      intro w hw
      change w ∈ tuples U i ×ˢ tuples U i at hw
      exact mem_product.mpr ⟨ih (mem_product.mp hw).1, ih (mem_product.mp hw).2⟩
  have hexact := finite_sum_exact_planar χ μ hχ g U Δ k
    (fun w hw => horth w (htup (k+1) hw))
  let m := 2^(k+1)
  let A (a : Ω) : ℝ := ‖characterSum (χ a) U g‖
  have hA (a : Ω) : 0 ≤ A a := norm_nonneg _
  have htotal : ((U.card : ℝ) * (n:ℝ)^(-η)) ≤ ∑ a, ν a * A a := by
    calc
      _ = ∑ _r ∈ U, (n:ℝ)^(-η) := by simp [nsmul_eq_mul]
      _ ≤ ∑ r ∈ U, ∑ a, ν a * (χ a (g r)).re :=
        sum_le_sum fun r hr => hb r (hU hr)
      _ = ∑ a, ν a * (characterSum (χ a) U g).re := by
        rw [sum_comm]
        simp [characterSum, Complex.re_sum, mul_sum]
      _ ≤ _ := sum_le_sum fun a _ => mul_le_mul_of_nonneg_left (Complex.re_le_norm _) (hν a)
  have hm : (1:ℝ) ≤ m := by
    exact_mod_cast (Nat.succ_le_of_lt (show 0 < m by unfold m; positivity))
  have hj : (∑ a, ν a * A a)^m ≤ ∑ a, ν a * (A a)^m := by
    simpa only [smul_eq_mul, Real.rpow_natCast] using
      (convexOn_rpow hm).map_sum_le (fun a _ => hν a) hνsum (fun a _ => hA a)
  calc
    _ ≤ (∑ a, ν a * A a)^m :=
      pow_le_pow_left₀ (mul_nonneg (Nat.cast_nonneg _) (Real.rpow_nonneg (Nat.cast_nonneg _) _))
        htotal _
    _ ≤ ∑ a, ν a * (A a)^m := hj
    _ ≤ ∑ a, ((n:ℝ)^J * μ a) * (A a)^m :=
      sum_le_sum fun a _ => mul_le_mul_of_nonneg_right (hden a) (pow_nonneg (hA a) _)
    _ = _ := by
      simp only [mul_assoc, ← mul_sum]
      rw [← hexact]

end

#print axioms signedLists_balance
#print axioms planarZero_test_of_short_lists
#print axioms signedCharacterSum_even_power
#print axioms finite_sum_exact_planar
#print axioms lowerPlanarMoment_of_finiteSpectrum
end AffineCollision.NativeSlopes

