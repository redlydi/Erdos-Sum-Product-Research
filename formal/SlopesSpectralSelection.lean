import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Finite heavy/rare valuation-filter selection (Dot-3 IV §1).
A node stores the measured squared norm at this node and the actual children;
a leaf stores its mass (number of physical labels). The analytic martingale
split is an explicit LOCAL hypothesis. No surviving leaf is assumed. -/

namespace SlopesSpectralSelection

inductive Tree where
  | leaf (n : ℕ) (energy : ℝ)
  | node (energy : ℝ) (heavy : Tree) (k : ℕ) (rare : Fin k → Tree)

namespace Tree

def mass : Tree → ℕ
  | leaf n _ => n
  | node _ h _ rs => h.mass + ∑ i, (rs i).mass

def energy : Tree → ℝ
  | leaf _ e => e
  | node e _ _ _ => e

/-- Each rare child has at most a 1/K fraction of the parent mass.
Energy propagation is exactly the one-step squared-norm inequality. -/
def Valid (A B : ℝ) (K : ℕ) : Tree → Prop
  | leaf n e => e ≤ (n : ℝ)^2
  | node e h k rs => (e ≤ A*h.energy + B*(∑ i, (rs i).energy)) ∧
      (∀ i : Fin k, K*(rs i).mass ≤ h.mass + ∑ v, (rs v).mass) ∧
      h.Valid A B K ∧ ∀ i, (rs i).Valid A B K

/-- The Boolean list marks rare steps with true. Different leaves may have
the same list; all claims apply to every physical leaf represented. -/
inductive Path : Tree → List Bool → ℕ → Prop where
  | leaf {n e} : Path (.leaf n e) [] n
  | heavy {e h k rs p n} : Path h p n → Path (.node e h k rs) (false::p) n
  | rare {e h k rs p n} (i : Fin k) : Path (rs i) p n →
      Path (.node e h k rs) (true::p) n

theorem rare_mass {A B : ℝ} {K n : ℕ} {t : Tree} {p : List Bool}
    (hp : Path t p n) (hv : t.Valid A B K) : K^(p.count true)*n ≤ t.mass := by
  induction hp with
  | leaf => simp [mass]
  | @heavy e h k rs p n hp ih =>
    have h1 := ih hv.2.2.1
    simp [List.count_cons, mass] at *
    omega
  | @rare e h k rs p n i hp ih =>
    have h1 := Nat.mul_le_mul_left K (ih (hv.2.2.2 i))
    have h2 := hv.2.1 i
    simpa [List.count_cons, pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm,
      mass] using h1.trans h2

/-- Extract the bounded rare depth from the mass hierarchy, rather than
assuming a bound on how many times a path can be exceptional. -/
theorem rare_depth {A B : ℝ} {K n R : ℕ} {t : Tree} {p : List Bool}
    (hp : Path t p n) (hv : t.Valid A B K) (hn : 0 < n) (hK : 0 < K)
    (ht : t.mass < K^(R+1)) : p.count true ≤ R := by
  have hm := rare_mass hp hv
  by_contra! h
  have h1 := Nat.pow_le_pow_right hK (show R+1 ≤ p.count true by omega)
  have h2 : K^(p.count true) ≤ K^(p.count true)*n := by
    simpa using Nat.mul_le_mul_left (K^p.count true) (show 1 ≤ n by omega)
  omega

def charge (A B : ℝ) (p : List Bool) : ℝ := A^(p.count false)*B^(p.count true)

theorem charge_le {A B : ℝ} {H R n K : ℕ} {t : Tree} {p : List Bool}
    (hp : Path t p n) (hv : t.Valid A B K) (hn : 0 < n) (hK : 0 < K)
    (hA : 1 ≤ A) (hB : 1 ≤ B) (hH : p.length ≤ H) (hR : t.mass < K^(R+1)) :
    charge A B p ≤ A^H*B^R := by
  exact mul_le_mul (pow_le_pow_right₀ hA (List.count_le_length.trans hH))
    (pow_le_pow_right₀ hB (rare_depth hp hv hn hK hR)) (by positivity) (by positivity)

/-- Unrolling a weighted tree without paying the number of branches.
The leaf constraint is imposed only on nonempty leaves; empty children need
not obey a path-length bound. -/
theorem energy_from_leaves {A B : ℝ} {K : ℕ} (hA : 0 ≤ A) (hB : 0 ≤ B)
    (t : Tree) (hv : t.Valid A B K) (w C : ℝ) (hw : 0 ≤ w)
    (leafCap : ∀ p n, Path t p n → 0 < n → w * charge A B p * n ≤ C) :
    w*t.energy ≤ C * t.mass := by
  induction t generalizing w with
  | leaf n e =>
    have he := mul_le_mul_of_nonneg_left hv hw
    by_cases hn : n=0
    · subst n
      simpa [Valid,energy,mass] using he
    · have h := leafCap [] n Path.leaf (Nat.pos_of_ne_zero hn)
      simp [charge] at h
      have hh := mul_le_mul_of_nonneg_right h (Nat.cast_nonneg n : (0:ℝ) ≤ n)
      calc
        w*e ≤ w*(n:ℝ)^2 := he
        _ = w*n*n := by ring
        _ ≤ _ := hh
  | node e h k rs ih ir =>
    obtain ⟨hl, _, vh, vr⟩ := hv
    have H := ih vh (w*A) (mul_nonneg hw hA) (by
      intro p n hp hn
      simpa [charge,List.count_cons,pow_succ,mul_assoc,mul_left_comm,mul_comm]
        using leafCap (false::p) n (Path.heavy hp) hn)
    have R : ∀ i : Fin k, w*B*(rs i).energy ≤ C*(rs i).mass := by
      intro i
      apply ir i (vr i) (w*B) (mul_nonneg hw hB)
      intro p n hp hn
      simpa [charge,List.count_cons,pow_succ,mul_assoc,mul_left_comm,mul_comm]
        using leafCap (true::p) n (Path.rare i hp) hn
    have HH := add_le_add H (Finset.sum_le_sum (s := Finset.univ) (fun i _ => R i))
    calc
      w*e ≤ w*(A*h.energy+B*∑ i,(rs i).energy) :=
        mul_le_mul_of_nonneg_left hl hw
      _ = (w*A)*h.energy + ∑ i, (w*B)*(rs i).energy := by
        rw [← Finset.mul_sum]; ring
      _ ≤ C*h.mass+∑ i, C*(rs i).mass := HH
      _ = C*(node e h k rs).mass := by simp [mass,Finset.mul_sum,mul_add]

/-- Quantitative large leaf from measured root energy. The local inequalities,
root mass and total filter count are the only tree inputs. -/
theorem exists_large_leaf {A B s : ℝ} {K R H : ℕ} (t : Tree)
    (hA : 1 ≤ A) (hB : 1 ≤ B) (hK : 0 < K)
    (hv : t.Valid A B K) (hR : t.mass < K^(R+1))
    (hH : ∀ p n, Path t p n → 0 < n → p.length ≤ H)
    (hroot : (A^H*B^R*s)*t.mass < t.energy) :
    ∃ p n, Path t p n ∧ s < (n : ℝ) := by
  by_contra! bad
  have h := energy_from_leaves (show 0≤A by linarith) (show 0≤B by linarith)
    t hv 1 (A^H*B^R*s) (by norm_num) (by
      intro p n hp hn
      rw [one_mul]
      exact mul_le_mul (charge_le hp hv hn hK hA hB (hH p n hp hn) hR) (bad p n hp)
        (Nat.cast_nonneg _) (by positivity))
  linarith

#print axioms rare_depth
#print axioms energy_from_leaves
#print axioms exists_large_leaf
end Tree
end SlopesSpectralSelection
