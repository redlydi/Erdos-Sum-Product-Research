import SumProduct.AffineCollision.AdaptiveSurvival
import SumProduct.Reduction.RealWalkBounds
import Mathlib.Tactic

/-! The two descriptions of a walk use the same physical histories. This
adapter passes from the finite histories of adaptive survival to the
actual rational moves in the weighted residual count, without a
representative choice, a branch count factor, or a mass assumption. -/
namespace AffineCollision.ActualWalk
open scoped BigOperators
open AffineCollision.AdaptiveSurvival AffineCollision.Residual AffineCollision.RealWalk

def start {X : Type*} : (n : ℕ) → Hist X n → X
  | 0, x => x
  | n+1, p => start n p.1

def word {X : Type*} (q : X → ℚ) : (k : ℕ) → Hist X (2*k) → Word
  | 0, _ => []
  | k+1, p => (q p.1.2 / q (last (2*k) p.1.1), q p.2 - q p.1.2) :: word q k p.1.1

theorem word_length {X : Type*} (q : X → ℚ) (k : ℕ) (p : Hist X (2*k)) :
    (multipliers (word q k p)).length = k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change (multipliers (word q k p.1.1)).length + 1 = k + 1
    rw [ih]

theorem word_eval {X : Type*} (q : X → ℚ) (hq : ∀ x, q x ≠ 0)
    (k : ℕ) (p : Hist X (2*k)) :
    eval (q (start (2*k) p)) (word q k p) = q (last (2*k) p) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change q p.1.2 / q (last (2*k) p.1.1) *
        eval (q (start (2*k) p.1.1)) (word q k p.1.1) + (q p.2 - q p.1.2) =
      q p.2
    rw [ih,div_mul_cancel₀ _ (hq _)]
    ring

/-- At fixed actual start, an affine record recovers all vertices including
the intermediate vertices, even though no separate identities were stored. -/
theorem word_injective {X : Type*} (q : X → ℚ)
    (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0) (k : ℕ)
    (p p' : Hist X (2*k)) (hs : start (2*k) p = start (2*k) p')
    (hw : word q k p = word q k p') : p = p' := by
  induction k with
  | zero => exact hs
  | succ k ih =>
    rw [word,word] at hw
    obtain ⟨hh,ht⟩ := List.cons.inj hw
    have old := ih p.1.1 p'.1.1 hs ht
    have hm := (Prod.mk.inj hh).1
    rw [old] at hm
    have mid : p.1.2 = p'.1.2 := hi ((div_left_inj' (hq _)).mp hm)
    have he := (Prod.mk.inj hh).2
    rw [mid] at he
    have fin : p.2 = p'.2 := hi (sub_left_inj.mp he)
    exact Prod.ext (Prod.ext old mid) fin

/-- The deletion-aware history is dominated by the unpruned real replay
at the same physical start, preserving its actual starting mass. -/
theorem weight_factor {X : Type*} (q : X → ℚ) (hq : ∀ x, q x ≠ 0)
    (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x)
    (L : (n : ℕ) → Hist X n → X → ℝ) (hL : ∀ n p x, 0 ≤ L n p x)
    (M P : ℚ → ℚ → ℝ)
    (hM : ∀ x r, 0 ≤ M x r) (hP : ∀ x h, 0 ≤ P x h)
    (hML : ∀ k (p : Hist X (2*k)) y,
      L (2*k) p y ≤ M (q (last (2*k) p)) (q y / q (last (2*k) p)))
    (hPL : ∀ k (p : Hist X (2*k+1)) y,
      L (2*k+1) p y ≤ P (q (last (2*k+1) p)) (q y - q (last (2*k+1) p)))
    (k : ℕ) (p : Hist X (2*k)) :
    weights π L (2*k) p ≤ π (start (2*k) p) * replay M P (q (start (2*k) p)) (word q k p) := by
  induction k with
  | zero => change π p ≤ π p * 1; simp
  | succ k ih =>
    let x := q (last (2*k) p.1.1)
    let r := q p.1.2 / x
    let h := q p.2 - q p.1.2
    let a := start (2*k) p.1.1
    let u := word q k p.1.1
    have heval : eval (q a) u = x := word_eval q hq k p.1.1
    have hmid : r * x = q p.1.2 := div_mul_cancel₀ _ (hq _)
    change weights π L (2*k) p.1.1 * L (2*k) p.1.1 p.1.2 * L (2*k+1) p.1 p.2 ≤
      π a * (M (eval (q a) u) r * P (r * eval (q a) u) h * replay M P (q a) u)
    rw [heval,hmid]
    have h₁ := mul_le_mul (ih p.1.1) (hML k p.1.1 p.1.2) (hL ..)
      (mul_nonneg (hπ _) (replay_nonneg M P _ hM hP _))
    exact (mul_le_mul h₁ (hPL k p.1 p.2) (hL ..)
      (mul_nonneg (mul_nonneg (hπ _) (replay_nonneg M P _ hM hP _)) (hM ..))).trans
      (by change π a * replay M P (q a) u * M x r * P (q p.1.2) h ≤ _; ring_nf; rfl)

theorem adaptive_upper {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0)
    (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x) (hπ₁ : ∑ x, π x = 1)
    (L : (n : ℕ) → Hist X n → X → ℝ) (hL : ∀ n p x, 0 ≤ L n p x)
    (M P : ℚ → ℚ → ℝ) (hM : ∀ x r, 0 ≤ M x r) (hP : ∀ x h, 0 ≤ P x h)
    (hML : ∀ k (p : Hist X (2*k)) y,
      L (2*k) p y ≤ M (q (last (2*k) p)) (q y / q (last (2*k) p)))
    (hPL : ∀ k (p : Hist X (2*k+1)) y,
      L (2*k+1) p y ≤ P (q (last (2*k+1) p)) (q y - q (last (2*k+1) p)))
    (H R Z : Finset ℚ) (cap k : ℕ) (Pcap : ℝ) (w : ℚ → ℝ)
    (hPc : 0 ≤ Pcap) (hw : ∀ r, 0 ≤ w r)
    (hgood : ∀ (p : Hist X (2*k)), weights π L (2*k) p ≠ 0 →
      q (last (2*k) p) ∈ Z ∧
      (∀ r ∈ multipliers (word q k p), r ∈ R) ∧
      permitted H cap (multipliers (word q k p)) ∧
      (∀ a ∈ word q k p, a.2 ∈ H) ∧
      pathCaps M P w Pcap (q (start (2*k) p)) (word q k p)) :
    total π L (2*k) ≤ (Z.card : ℝ) * ((cap:ℝ)*Pcap*(∑ r ∈ R,w r))^k := by
  classical
  let G := Finset.univ.filter (fun p : Hist X (2*k) => weights π L (2*k) p ≠ 0)
  let C := (Z.card : ℝ) * ((cap:ℝ)*Pcap*(∑ r ∈ R,w r))^k
  have heq : total π L (2*k) = ∑ p ∈ G, weights π L (2*k) p := by
    symm
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro p hu hg
    by_contra hn
    exact hg (Finset.mem_filter.mpr ⟨hu,hn⟩)
  rw [heq, ← Finset.sum_fiberwise_of_maps_to
    (g := start (2*k)) (t := Finset.univ) (fun _ _ => Finset.mem_univ _) (weights π L (2*k))]
  change (∑ a : X, ∑ p ∈ G.filter (fun p => start (2*k) p = a),
    weights π L (2*k) p) ≤ C
  have hC : ∀ a : X, (∑ p ∈ G.filter (fun p => start (2*k) p = a),
      weights π L (2*k) p) ≤ π a * C := by
    intro a
    let V := G.filter (fun p => start (2*k) p = a)
    let F := V.image (word q k)
    have hdata : ∀ p ∈ V, weights π L (2*k) p ≠ 0 ∧ start (2*k) p = a := by
      intro p hp
      obtain ⟨hg,hs⟩ := Finset.mem_filter.mp hp
      exact ⟨(Finset.mem_filter.mp hg).2,hs⟩
    have hFi : ∀ p ∈ V, ∀ p' ∈ V, word q k p = word q k p' → p = p' := by
      intro p hp p' hp'
      apply word_injective q hi hq k p p'
      exact (hdata p hp).2.trans (hdata p' hp').2.symm
    have hf : ∀ u ∈ F, eval (q a) u ∈ Z ∧ (multipliers u).length = k ∧
        (∀ r ∈ multipliers u, r ∈ R) ∧ permitted H cap (multipliers u) ∧
        ∀ d ∈ u, d.2 ∈ H := by
      intro u hu
      obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨hp0,hs⟩ := hdata p hp
      obtain ⟨hz,hr,hper,hd,_⟩ := hgood p hp0
      have hev := word_eval q hq k p
      rw [hs] at hev
      exact ⟨hev ▸ hz,word_length q k p,hr,hper,hd⟩
    have hcaps : ∀ u ∈ F, pathCaps M P w Pcap (q a) u := by
      intro u hu
      obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨hp0,hs⟩ := hdata p hp
      simpa only [hs] using (hgood p hp0).2.2.2.2
    have hF := kept_replay_upper H R Z cap k F (q a) M P
      (replay M P (q a)) Pcap w hM hP hPc hw hf hcaps (fun _ _ => le_rfl)
    calc
      _ ≤ ∑ p ∈ V, π a * replay M P (q a) (word q k p) := by
        apply Finset.sum_le_sum
        intro p hp
        simpa only [(hdata p hp).2] using weight_factor q hq π hπ L hL M P hM hP hML hPL k p
      _ = π a * ∑ u ∈ F, replay M P (q a) u := by
        rw [Finset.mul_sum,Finset.sum_image hFi]
      _ ≤ π a * C := mul_le_mul_of_nonneg_left hF (hπ a)
  calc
    _ ≤ ∑ a : X, π a * C := Finset.sum_le_sum (fun a _ => hC a)
    _ = C := by rw [← Finset.sum_mul,hπ₁,one_mul]

/-- End-to-end finite weighted contradiction with explicit numeric margin.
Only the physical envelope and the actual losses of the chosen pruning
policy remain as inputs. -/
theorem survival_incompatible {X : Type*} [Fintype X]
    (π : X → ℝ) (hπ₁ : ∑ x, π x = 1)
    (L : (n : ℕ) → Hist X n → X → ℝ) (err : ℕ → ℝ)
    (hloss : ∀ n, ∑ e, weights π L n e * (1 - ∑ x, L n e x) ≤ err n)
    (k : ℕ) (C : ℝ)
    (hupper : total π L (2*k) ≤ C)
    (hmargin : C < 1 - ∑ j ∈ Finset.range (2*k), err j) : False :=
  (not_lt_of_ge ((survival π hπ₁ L err hloss (2*k)).trans hupper)) hmargin

#print axioms word_eval
#print axioms word_injective
#print axioms weight_factor
#print axioms adaptive_upper
#print axioms survival_incompatible
end AffineCollision.ActualWalk

