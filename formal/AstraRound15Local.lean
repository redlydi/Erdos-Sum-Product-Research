import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace AstraRound15

-- The two GP anchor relations imply the same cross-multiplied recurrence
-- at z = 1, 2, 4. We check the resulting Möbius rigidity step.
theorem anchor_rigidity (a b c d s : ℚ)
    (hs : s ≠ 1) (hdet : a*d-b*c ≠ 0)
    (h1 : (c+2*d)*(a+b) = s*(c+d)*(a+2*b))
    (h2 : (c+4*d)*(a+2*b) = s*(c+2*d)*(a+4*b))
    (h4 : (c+8*d)*(a+4*b) = s*(c+4*d)*(a+8*b)) :
    (b = 0 ∧ c = 0) ∨ (a = 0 ∧ d = 0) := by
  have hc : (1-s)*(a*c) = 0 := by nlinarith only [h1,h2,h4]
  have hb : (1-s)*(b*d) = 0 := by nlinarith only [h1,h2,h4]
  have hz : (1-s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs)
  have hc' : a*c = 0 := (mul_eq_zero.mp hc).resolve_left hz
  have hb' : b*d = 0 := (mul_eq_zero.mp hb).resolve_left hz
  rcases mul_eq_zero.mp hc' with ha | hcc
  · rcases mul_eq_zero.mp hb' with hbb | hd
    · exfalso
      apply hdet
      simp [ha, hbb]
    · exact Or.inr ⟨ha,hd⟩
  · rcases mul_eq_zero.mp hb' with hbb | hd
    · exact Or.inl ⟨hbb,hcc⟩
    · exfalso
      apply hdet
      simp [hcc,hd]

end AstraRound15

#print axioms AstraRound15.anchor_rigidity
namespace AstraRound15

theorem two_edge_stress (x y u v : ℚ) (hne : x ≠ y)
    (h₁ : u+v=0) (h₂ : x*u+y*v=0) : u=0 ∧ v=0 := by
  have h : (x-y)*u=0 := by linear_combination h₂ - y*h₁
  have hu : u=0 := (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hne)
  exact ⟨hu, by simpa [hu] using h₁⟩

theorem balanced_four_cycle (a b c d h : ℚ) (hn : h ≠ 0)
    (h₁ : a*c=b*d) (h₂ : (a+h)*(c+h)=(b+h)*(d+h)) :
    a=b ∨ a=d := by
  have hl : h*((a+c)-(b+d))=0 := by linear_combination h₂ - h₁
  have hs : (a+c)-(b+d)=0 := (mul_eq_zero.mp hl).resolve_left hn
  have hp : (a-b)*(a-d)=0 := by linear_combination a*hs - h₁
  rcases mul_eq_zero.mp hp with he | he
  · exact Or.inl (sub_eq_zero.mp he)
  · exact Or.inr (sub_eq_zero.mp he)

theorem product_row_discriminant (x y s p : ℚ) (hs : x+y=s)
    (hp : x*y=p) : (x-y)^2=s^2-4*p := by
  rw [← hs, ← hp]
  ring

theorem affine_pattern_discriminant (x y u v s p d q : ℚ)
    (hxy : x+y=s) (huv : u+v=s)
    (hp : x*y=p) (hq : u*v=p+q*d) :
    (u-v)^2=(x-y)^2-4*q*d := by
  calc
    (u-v)^2=s^2-4*(p+q*d) := product_row_discriminant u v s (p+q*d) huv hq
    _=(x-y)^2-4*q*d := by rw [product_row_discriminant x y s p hxy hp]; ring

end AstraRound15

#print axioms AstraRound15.two_edge_stress
#print axioms AstraRound15.balanced_four_cycle
#print axioms AstraRound15.product_row_discriminant
#print axioms AstraRound15.affine_pattern_discriminant

namespace AstraRound15

theorem two_residual_shifts (h u v a b : ℚ) (hh : h ≠ 0)
    (hp : u*v = a*b) (hs : (u+h)*(v+h) = (a+h)*(b+h)) :
    (u=a ∧ v=b) ∨ (u=b ∧ v=a) := by
  have hc : h * (u+v-(a+b)) = 0 := by linear_combination hs - hp
  have he := sub_eq_zero.mp ((mul_eq_zero.mp hc).resolve_left hh)
  have he' : (u-a)*(u-b)=0 := by linear_combination u*he - hp
  rcases mul_eq_zero.mp he' with h₁ | h₂
  · have H := sub_eq_zero.mp h₁
    exact Or.inl ⟨H, by simpa [H] using he⟩
  · have H := sub_eq_zero.mp h₂
    exact Or.inr ⟨H, by simpa [H, add_comm a b] using he⟩

theorem cubic_stress_propagates (x y z a b c : ℚ) (hyz : y ≠ z)
    (h₀ : a+b+c = 0) (h₁ : x*a+y*b+z*c=0) (ha : a=0) : b=0 ∧ c=0 := by
  subst a
  exact two_edge_stress y z b c hyz (by simpa using h₀) (by simpa using h₁)

end AstraRound15

#print axioms AstraRound15.two_residual_shifts
#print axioms AstraRound15.cubic_stress_propagates

namespace AstraRound15
theorem off_diagonal_holonomy (x u h f g : ℚ) (hh : h ≠ 0)
    (hu : u = f*x) (hv : u+h = g*(x+h)) (hne : x ≠ u) :
    f ≠ g ∧ x = h*(g-1)/(f-g) := by
  have hr : x*(f-g) = h*(g-1) := by linear_combination hv-hu
  have hg : f ≠ g := by
    intro he
    have H : h*(g-1)=0 := by simpa [he] using hr.symm
    have hg₁ := sub_eq_zero.mp ((mul_eq_zero.mp H).resolve_left hh)
    exact hne (by simpa [he, hg₁] using hu.symm)
  exact ⟨hg, (eq_div_iff (sub_ne_zero.mpr hg)).2 hr⟩
end AstraRound15

#print axioms AstraRound15.off_diagonal_holonomy
