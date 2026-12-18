import V9
import SumProduct.AffineCollision.Shifts.Arithmetic

/-! Actual same-toolchain linkage, checked independently of the upstream proof
of the CommonPrimeSupportGeneralPosition input. -/

namespace AffineCollision.PhysicalShifts.Monomialization

open Filter

theorem nativeOneBlock_of_qiuCover (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (k J : ℕ) {θ ζ : ℝ} (hθ : 0 ≤ θ) (hζ : 0 < ζ) :
    NativeOneBlock k J θ ζ := by
  classical
  obtain ⟨N,hN⟩ := Erdos52.Record.monomial_count gp [k+1] (k+k) J hθ hζ
  filter_upwards [eventually_ge_atTop N] with n hn
  intro Z hZ hpos hsize E hpopular a c he
  let P : Erdos52.Record.Data [k+1] → Prop := fun q =>
    NativeEquation c q.1
  let M : Erdos52.Record.Powers (k+k) [k+1] := (a,())
  have hP : Erdos52.Record.Equations [k+1] P := by
    refine ⟨by omega, ⟨c, ?_⟩, ?_⟩
    · intro u v hv
      exact hv
    · intro u
      trivial
  have hp : ∀ x ∈ E, ∀ j, Erdos52.mulOverlap Z n θ (x j / (fun _ : Fin (k+k) => (1:ℚ)) j) := by
    intro x hx j
    simpa [NativePopular, Erdos52.mulOverlap] using hpopular x hx j
  have hbound := hN n hn Z hZ hpos hsize E (fun _ => 1)
    (fun _ => by norm_num) hp M P hP
    (by intro x hx; exact he x hx)
  let F := E.image (Erdos52.Record.eval [k+1] M)
  have heq : E.image (fun x j => evalAxis (a j) x) =
      F.image (fun q : Erdos52.Record.Data [k+1] => q.1) := by
    unfold F
    rw [Finset.image_image]
    rfl
  rw [heq]
  have hF : ((F.image fun q : Erdos52.Record.Data [k+1] => q.1).card:ℝ) ≤
      (F.card:ℝ) := by exact_mod_cast Finset.card_image_le
  exact hF.trans hbound

theorem exactArithmetic_of_qiuCover (gp : Erdos52.CommonPrimeSupportGeneralPosition) (B m : ℕ) :
    ExactArithmetic B m :=
    oneBlock_of_native B m
      (nativeOneBlock_of_qiuCover gp (B+2) (8*(B+2)*m+2) (by norm_num) (by norm_num))

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.exactArithmetic_of_qiuCover
