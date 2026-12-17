import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Prod
namespace SumProduct
def part (q x : ℤ) := (0 ≤ q ∧ q ≤ x) ∨ (x ≤ q ∧ q ≤ 0)
private def matchFlow (x y : ℤ) : ℤ := min (max x 0) (max (-y) 0) - min (max (-x) 0) (max y 0)
private lemma match_spec (x y : ℤ) :
    part (matchFlow x y) x ∧ part (-(matchFlow x y)) y ∧
    ((0 ≤ x - matchFlow x y ∧ 0 ≤ y + matchFlow x y) ∨
     (x - matchFlow x y ≤ 0 ∧ y + matchFlow x y ≤ 0)) := by
  unfold part matchFlow
  omega
private lemma quad (x y z w : ℤ) (hs : x+y+z+w=0)
    (hxy : (0 ≤ x ∧ 0 ≤ y) ∨ (x ≤ 0 ∧ y ≤ 0))
    (hzw : (0 ≤ z ∧ 0 ≤ w) ∨ (z ≤ 0 ∧ w ≤ 0)) :
    ∃ a b c d : ℤ,
      x = a+b ∧ y = c+d ∧ z = -a-c ∧ w = -b-d ∧
      part a x ∧ part b x ∧ part c y ∧ part d y ∧
      part (-a) z ∧ part (-c) z ∧ part (-b) w ∧ part (-d) w := by
  obtain ⟨h₁,h₂,h₃⟩ := match_spec x z
  refine ⟨matchFlow x z, x - matchFlow x z, -z - matchFlow x z, y + z + matchFlow x z, ?_⟩
  unfold part at *
  omega
private lemma split3 (x r a b : ℤ)
    (hr : part r x) (h : x-r=a+b)
    (ha : part a (x-r)) (hb : part b (x-r)) :
    x.natAbs = a.natAbs + b.natAbs + r.natAbs := by
  unfold part at *
  omega

private lemma flow (x y z w : ℤ) (hs : x+y+z+w=0) :
    ∃ a b c d r s : ℤ,
      x = a+b+r ∧ y = c+d-r ∧ z = -a-c+s ∧ w = -b-d-s ∧
      x.natAbs = a.natAbs + b.natAbs + r.natAbs ∧
      y.natAbs = c.natAbs + d.natAbs + r.natAbs ∧
      z.natAbs = a.natAbs + c.natAbs + s.natAbs ∧
      w.natAbs = b.natAbs + d.natAbs + s.natAbs := by
  let r := matchFlow x y
  let s := matchFlow z w
  obtain ⟨hr,hr',hxy⟩ := match_spec x y
  obtain ⟨hs₁,hs₂,hzw⟩ := match_spec z w
  obtain ⟨a,b,c,d,hx,hy,hz,hw,ha,hb,hc,hd,ha',hc',hb',hd'⟩ :=
    quad (x-r) (y+r) (z-s) (w+s) (by omega) hxy hzw
  refine ⟨a,b,c,d,r,s,by omega,by omega,by omega,by omega,split3 x r a b hr hx ha hb,?_,?_,?_⟩
  · simpa only [Int.natAbs_neg] using split3 y (-r) c d hr' (by omega)
      (by rw [sub_neg_eq_add]; exact hc) (by rw [sub_neg_eq_add]; exact hd)
  · simpa only [Int.natAbs_neg] using split3 z s (-a) (-c) hs₁ (by omega) ha' hc'
  · simpa only [Int.natAbs_neg] using split3 w (-s) (-b) (-d) hs₂ (by omega)
      (by rw [sub_neg_eq_add]; exact hb') (by rw [sub_neg_eq_add]; exact hd')

/-- Every balanced quadruple of signed exponent vectors admits six edge labels
that sum with signs to those vectors and have no cancellation at a vertex. -/
theorem signed_flow {ι : Type*} (x y z w : ι → ℤ)
    (h : ∀ i, x i + y i + z i + w i = 0) :
    ∃ a b c d r s : ι → ℤ, ∀ i,
      x i = a i + b i + r i ∧ y i = c i + d i - r i ∧
      z i = -a i - c i + s i ∧ w i = -b i - d i - s i ∧
      (x i).natAbs = (a i).natAbs + (b i).natAbs + (r i).natAbs ∧
      (y i).natAbs = (c i).natAbs + (d i).natAbs + (r i).natAbs ∧
      (z i).natAbs = (a i).natAbs + (c i).natAbs + (s i).natAbs ∧
      (w i).natAbs = (b i).natAbs + (d i).natAbs + (s i).natAbs := by
  choose a b c d r s hs using fun i => flow (x i) (y i) (z i) (w i) (h i)
  exact ⟨a,b,c,d,r,s,hs⟩

#print axioms signed_flow
end SumProduct
