import SumProduct.Reduction.RationalWalkConstraints
import SumProduct.AffineCollision.ReturnBoards
import Mathlib.Tactic

/-! The board attached to genuine layout provenance. In the Slopes
case one common coefficient word works on all addresses, including
those selected by maximal matching rather than by a path. -/
namespace AffineCollision.BinnedReturn
open scoped BigOperators

def coeffs : (rs : List ℚ) → Fin rs.length → ℚ
  | [], i => Fin.elim0 i
  | r :: rs, i => Fin.cases 1 (fun j => r * coeffs rs j) i

theorem residual_decomp (H : Finset ℚ) (rs : List ℚ) (x : ℚ)
    (hx : x ∈ AffineCollision.Residual.residuals H rs) :
    ∃ ds : Fin rs.length → ℚ, (∀ i, ds i ∈ H) ∧ x = ∑ i, coeffs rs i * ds i := by
  induction rs generalizing x with
  | nil =>
    have h0 : x=0 := by simpa [AffineCollision.Residual.residuals] using hx
    refine ⟨fun i => Fin.elim0 i,fun i => Fin.elim0 i,?_⟩
    simp [h0]
  | cons r rs ih =>
    change x ∈ (AffineCollision.Residual.residuals H rs ×ˢ H).image (fun a => r*a.1+a.2) at hx
    obtain ⟨⟨z,h⟩,hp,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨hz,hh⟩ := Finset.mem_product.mp hp
    obtain ⟨ds,hds,hd⟩ := ih z hz
    refine ⟨Fin.cases h ds,?_ ,?_⟩
    · intro i
      refine Fin.cases ?_ (fun j => ?_) i
      · simpa using hh
      · simpa using hds j
    · change r*z+h = ∑ i : Fin (rs.length+1), coeffs (r::rs) i * Fin.cases h ds i
      rw [Fin.sum_univ_succ (fun i : Fin (rs.length+1) => coeffs (r::rs) i * Fin.cases h ds i)]
      simp only [coeffs,Fin.cases_zero,Fin.cases_succ, one_mul]
      simp_rw [mul_assoc]
      rw [← Finset.mul_sum,← hd]
      ring

theorem additive_return_neg (T : Finset ℚ) (h : ℚ) :
    (T.filter (fun z => z+h ∈ T)).card ≤ (T.filter (fun z => z+(-h) ∈ T)).card := by
  apply Finset.card_le_card_of_injOn (fun z => z+h)
  · intro z hz
    obtain ⟨ha,hb⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨hb,by simpa using ha⟩
  · intro _ _ _ _ hh
    exact add_right_cancel hh

theorem slope_board_with_provenance {N : ℕ} (X : SlopesLayout N)
    (H R T Z : Finset ℚ) (rs : List ℚ)
    (hT : T.Nonempty) (hZ : Z.Nonempty) (hZpos : ∀ z ∈ Z, 0 < z)
    (hx : ∀ a, X.x a ∈ AffineCollision.Residual.residuals H rs)
    (hy : ∀ a, -X.y a ∈ H) (hr : ∀ i, X.slope i ∈ R)
    (p : ℝ) (hp : 0 ≤ p)
    (hretH : ∀ h ∈ H, p*T.card ≤ ((T.filter fun z => z+h ∈ T).card : ℝ))
    (hretR : ∀ r ∈ R, p*Z.card ≤ ((Z.filter fun z => z*r ∈ Z).card : ℝ)) :
    ∃ W : Finset SlopeGroup, W.Nonempty ∧ W.card = T.card^(rs.length+1)*Z.card ∧
      ∀ a, p^(rs.length+2)*W.card ≤ ((W.filter fun z => z+slopeGroupLabel X a ∈ W).card : ℝ) := by
  choose ds hdmem hdx using (fun a => residual_decomp H rs (X.x a) (hx a))
  refine slopeBoard_of_scalar X T Z hT hZ hZpos (coeffs rs) ds hdx p hp ?_ ?_ ?_
  · intro a i
    exact hretH _ (hdmem a i)
  · intro a
    have hu := additive_return_neg T (-X.y a)
    rw [neg_neg] at hu
    exact (hretH _ (hy a)).trans (by exact_mod_cast hu)
  · intro a
    exact hretR _ (hr a.1)

theorem product_factors (R : Finset ℚ) (x : ℚ) (hx : x ∈ AffineCollision.Partner.products R) :
    ∃ ds : Fin 2 → ℚ, (∀ i, ds i ∈ R) ∧ x=∏ i, ds i := by
  obtain ⟨⟨l,r⟩,hp,he⟩ := Finset.mem_image.mp hx
  obtain ⟨hl,hr⟩ := Finset.mem_product.mp hp
  refine ⟨![l,r], ?_,?_⟩
  · intro i
    fin_cases i <;> simp [hl,hr]
  · simpa [Fin.prod_univ_two] using he.symm

theorem shift_board_with_provenance {N b : ℕ} (X : ShiftsLayout N b)
    (H R T Z : Finset ℚ)
    (hT : T.Nonempty) (hZ : Z.Nonempty) (hZpos : ∀ z ∈ Z, 0 < z)
    (hR : ∀ r ∈ R, r ≠ 0)
    (hl : ∀ a, X.x a/X.gauge (X.leftGauge a) ∈ AffineCollision.Partner.products R)
    (hr : ∀ a, X.y a/X.gauge (X.rightGauge a) ∈ AffineCollision.Partner.products R)
    (hs : ∀ i, X.shift i ∈ H)
    (p : ℝ) (hp : 0 ≤ p)
    (hretH : ∀ h ∈ H, p*T.card ≤ ((T.filter fun z => z+h ∈ T).card : ℝ))
    (hretR : ∀ r ∈ R, p*Z.card ≤ ((Z.filter fun z => z*r ∈ Z).card : ℝ)) :
    ∃ W : Finset ShiftGroup, W.Nonempty ∧ W.card = T.card*Z.card^4 ∧
      ∀ a, p^5*W.card ≤ ((W.filter fun z => z+shiftGroupLabel X a ∈ W).card : ℝ) := by
  choose l hlmem hleq using (fun a => product_factors R _ (hl a))
  choose r hrmem hreq using (fun a => product_factors R _ (hr a))
  exact shiftBoard_of_scalar X T Z hT hZ hZpos p hp l r hleq hreq
    (fun a i => hR _ (hlmem a i)) (fun a i => hR _ (hrmem a i))
    (fun a i => hretR _ (hlmem a i)) (fun a i => hretR _ (hrmem a i))
    (fun a => hretH _ (hs a.1))

/-- The palette and assigned gauges are extracted from original full
partner balls, not chosen freely for an eventual layout. -/
theorem gauges_of_full_balls (A R D : Finset ℚ) (hDA : D ⊆ A) (hD : D.Nonempty)
    (hDpos : ∀ z ∈ D, 0 < z) (hOne : 1 ∈ R)
    (hR : ∀ r ∈ R, r ≠ 0) (hinv : ∀ r ∈ R, r⁻¹ ∈ R)
    (L : ℕ) (hL : ∀ y ∈ D, L ≤ (AffineCollision.Partner.ball A R y).card) :
    ∃ b : ℕ, 1 ≤ b ∧ b*L ≤ A.card ∧
      ∃ (gauge : Fin b → ℚ) (assign : ℚ → Fin b),
        (∀ j, 0 < gauge j) ∧ (∀ y ∈ D, y/gauge (assign y) ∈ AffineCollision.Partner.products R) := by
  classical
  obtain ⟨C,hCD,hdis,hcover⟩ := AffineCollision.Partner.full_ball_centers A R D hDA hOne
  obtain ⟨z,hz⟩ := hD
  obtain ⟨c,hc,_⟩ := hcover z hz
  have hb : 0 < C.card := Finset.card_pos.mpr ⟨c,hc⟩
  let e : ↥C ≃ Fin C.card := Fintype.equivFinOfCardEq (Fintype.card_coe C)
  let g (j : Fin C.card) : ℚ := (e.symm j).val
  have hg (j : Fin C.card) : 0 < g j := hDpos _ (hCD ((e.symm j).property))
  choose center hcC hcoverC using hcover
  let a (y : ℚ) : Fin C.card := if hy : y ∈ D then e ⟨center y hy,hcC y hy⟩ else ⟨0,hb⟩
  refine ⟨C.card,hb,AffineCollision.Partner.centers_card_bound A R C L hdis
    (fun z hz => hL _ (hCD hz)),g,a,hg,?_⟩
  intro y hy
  obtain ⟨u,hu,hu'⟩ := hcoverC y hy
  have hga : g (a y) = center y hy := by simp [a,g,hy]
  rw [hga]
  exact AffineCollision.Partner.overlap_normalizes A R y _ u
    (hDpos _ (hCD (hcC y hy))).ne' hR hinv hu hu'

/-- Both genuine finite layouts can be sent directly to the return
obstruction using one and the same original scalar move pair. -/
theorem boards_from_dichotomy {N b k : ℕ} (H R D T Z : Finset ℚ)
    (hT : T.Nonempty) (hZ : Z.Nonempty) (hZpos : ∀ z ∈ Z, 0 < z)
    (hR : ∀ r ∈ R, r ≠ 0) (p : ℝ) (hp : 0 ≤ p)
    (hretH : ∀ h ∈ H, p*T.card ≤ ((T.filter fun z => z+h ∈ T).card : ℝ))
    (hretR : ∀ r ∈ R, p*Z.card ≤ ((Z.filter fun z => z*r ∈ Z).card : ℝ))
    (gauge : Fin b → ℚ) (assign : ℚ → Fin b)
    (hnorm : ∀ y ∈ D, y/gauge (assign y) ∈ AffineCollision.Partner.products R)
    (hsource : 
      (∃ S : ShiftsLayout N b, (∀ i, S.shift i ∈ H) ∧ S.gauge=gauge ∧
        ∀ a, S.x a ∈ D ∧ S.y a ∈ D ∧ S.leftGauge a=assign (S.x a) ∧
          S.rightGauge a=assign (S.y a)) ∨
      (∃ rs : List ℚ, rs.length < k ∧ (∀ r ∈ rs, r ∈ R) ∧
        ∃ S : SlopesLayout N, (∀ i, S.slope i ∈ R) ∧
          ∀ a, S.x a ∈ AffineCollision.Residual.residuals H rs ∧ -S.y a ∈ H)) :
    (∃ X : ShiftsLayout N b, ∃ W : Finset ShiftGroup,
      W.Nonempty ∧ W.card = T.card*Z.card^4 ∧
        ∀ a, p^5*W.card ≤ ((W.filter fun z => z+shiftGroupLabel X a ∈ W).card : ℝ)) ∨
    (∃ j < k, ∃ X : SlopesLayout N, ∃ W : Finset SlopeGroup,
      W.Nonempty ∧ W.card = T.card^(j+1)*Z.card ∧
        ∀ a, p^(j+2)*W.card ≤ ((W.filter fun z => z+slopeGroupLabel X a ∈ W).card : ℝ)) := by
  rcases hsource with ⟨S,hS,hg,hpts⟩ | ⟨rs,hj,_,S,hS,hpts⟩
  · left
    refine ⟨S,shift_board_with_provenance S H R T Z hT hZ hZpos hR ?_ ?_ hS p hp hretH hretR⟩
    · intro a
      rw [hg,(hpts a).2.2.1]
      exact hnorm _ (hpts a).1
    · intro a
      rw [hg,(hpts a).2.2.2]
      exact hnorm _ (hpts a).2.1
  · right
    exact ⟨rs.length,hj,S,slope_board_with_provenance S H R T Z rs hT hZ hZpos
      (fun a => (hpts a).1) (fun a => (hpts a).2) hS p hp hretH hretR⟩

#print axioms boards_from_dichotomy
#print axioms gauges_of_full_balls
#print axioms residual_decomp
#print axioms slope_board_with_provenance
#print axioms shift_board_with_provenance
end AffineCollision.BinnedReturn

