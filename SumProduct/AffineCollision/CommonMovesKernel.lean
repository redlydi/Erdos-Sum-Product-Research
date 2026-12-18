import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace AffineCollision
namespace CommonMoves

lemma sequence_ge_pow (a : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (ha : ∀ i, 0 ≤ a i) (h0 : a 0 = 1) (h1 : c ≤ a 1)
    (hcv : ∀ i, a (i + 1)^2 ≤ a i * a (i + 2)) (m : ℕ) : c^m ≤ a m := by
  rcases hc.eq_or_lt with he | hp
  · have hz : c = 0 := he.symm
    subst c
    cases m with
    | zero => simp [h0]
    | succ m => simpa using ha (m+1)
  have hs : ∀ i, 0 < a i ∧ c * a i ≤ a (i + 1) := by
    intro i
    induction i with
    | zero => exact ⟨by rw [h0]; norm_num, by simpa [h0] using h1⟩
    | succ i ih =>
      have hn : 0 < a (i+1) := lt_of_lt_of_le (mul_pos hp ih.1) ih.2
      refine ⟨hn, ?_⟩
      have hh : (c * a (i+1)) * a i ≤ a (i+2) * a i := calc
        _ = (c * a i) * a (i+1) := by ring
        _ ≤ a (i+1)^2 := by rw [pow_two]; exact mul_le_mul_of_nonneg_right ih.2 hn.le
        _ ≤ _ := by simpa [mul_comm] using hcv i
      exact le_of_mul_le_mul_right hh ih.1
  induction m with
  | zero => simp [h0]
  | succ m ih =>
    calc c^(m+1) = c*c^m := by rw [pow_succ, mul_comm]
      _ ≤ c*a m := mul_le_mul_of_nonneg_left ih hc
      _ ≤ a (m+1) := (hs m).2

variable {V : Type*} [Fintype V]

noncomputable def act (T : V → V → ℝ) (f : V → ℝ) (i : V) : ℝ :=
  ∑ j, T i j * f j

noncomputable def dot (f g : V → ℝ) : ℝ := ∑ i, f i * g i

noncomputable def iter (T : V → V → ℝ) : ℕ → V → ℝ
  | 0 => fun _ => 1
  | k+1 => act T (iter T k)

lemma dot_act (T : V → V → ℝ) (symT : ∀ i j, T i j = T j i) (f g : V → ℝ) :
    dot (act T f) g = dot f (act T g) := by
  unfold dot act
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [symT j i]
  ring

lemma iter_shift (T : V → V → ℝ) (symT : ∀ i j, T i j = T j i) (n k : ℕ) :
    dot (iter T n) (iter T k) = dot (iter T 0) (iter T (n+k)) := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
    calc dot (iter T (n+1)) (iter T k) = dot (iter T n) (iter T (k+1)) :=
        dot_act T symT _ _
      _ = dot (iter T 0) (iter T (n+(k+1))) := ih (k+1)
      _ = _ := by rw [show n+(k+1) = n+1+k by omega]

noncomputable def evenMass (T : V → V → ℝ) (k : ℕ) : ℝ :=
  dot (iter T k) (iter T k)

lemma evenMass_zero (T : V → V → ℝ) : evenMass T 0 = (Fintype.card V : ℝ) := by
  simp [evenMass,dot,iter]

lemma evenMass_nonneg (T : V → V → ℝ) (k : ℕ) : 0 ≤ evenMass T k := by
  exact Finset.sum_nonneg fun i _ => mul_self_nonneg (iter T k i)

lemma evenMass_logConvex (T : V → V → ℝ) (symT : ∀ i j, T i j = T j i) (k : ℕ) :
    evenMass T (k+1)^2 ≤ evenMass T k * evenMass T (k+2) := by
  have heq : dot (iter T k) (iter T (k+2)) = evenMass T (k+1) := by
    unfold evenMass
    rw [iter_shift T symT k (k+2), iter_shift T symT (k+1) (k+1),
      show k+(k+2) = k+1+(k+1) by omega]
  rw [← heq]
  simpa [dot,evenMass,pow_two] using
    Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (iter T k) (iter T (k+2))

/-- Elementary all-m mean-degree inequality, with no spectral theorem. -/
theorem evenMass_lower [Nonempty V] (T : V → V → ℝ) (symT : ∀ i j, T i j = T j i)
    (p : ℝ) (hp : 0 ≤ p) (hdeg : p * (Fintype.card V:ℝ) ≤ ∑ i, ∑ j, T i j)
    (m : ℕ) : p^(2*m) * (Fintype.card V:ℝ) ≤ evenMass T m := by
  let n : ℝ := Fintype.card V
  have hn : 0 < n := by
    change (0 : ℝ) < (Fintype.card V : ℝ)
    exact_mod_cast (Fintype.card_pos : 0 < Fintype.card V)
  let a : ℕ → ℝ := fun k => evenMass T k / n
  have h0 : a 0 = 1 := by simp [a,evenMass_zero,n,show (Fintype.card V:ℝ) ≠ 0 from hn.ne']
  have h1 : p^2 ≤ a 1 := by
    apply (le_div_iff₀ hn).2
    have hcs := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset V)
      (fun _ => (1:ℝ)) (iter T 1)
    have hb : (∑ i, ∑ j, T i j)^2 ≤ n*evenMass T 1 := by
      simpa [iter,act,n,evenMass,dot,pow_two] using hcs
    have hpn : 0 ≤ p*n := mul_nonneg hp hn.le
    apply le_of_mul_le_mul_left _ hn
    calc n*(p^2*n) = (p*n)^2 := by ring
      _ ≤ (∑ i, ∑ j, T i j)^2 := pow_le_pow_left₀ hpn hdeg _
      _ ≤ n*evenMass T 1 := hb
  have hcv : ∀ k, a (k+1)^2 ≤ a k*a (k+2) := by
    intro k
    dsimp [a]
    rw [div_pow, div_mul_div_comm]
    simpa [pow_two] using div_le_div_of_nonneg_right (evenMass_logConvex T symT k) (sq_nonneg n)
  rw [pow_mul]
  exact (le_div_iff₀ hn).1 (sequence_ge_pow a (p^2) (sq_nonneg p)
    (fun k => div_nonneg (evenMass_nonneg T k) hn.le) h0 h1 hcv m)

#print axioms evenMass_lower

end CommonMoves
end AffineCollision

