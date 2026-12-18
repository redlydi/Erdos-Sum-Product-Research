import SumProduct.Reduction.LayoutExtraction
import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-! Exact rational specialization of the layout walk count. All histories are
genuine lists of multipliers and translations; the backwards states are the
translated residuals of the actual affine recurrences. -/
namespace AffineCollision.Residual
open AffineCollision.Layout

abbrev Word := List (ℚ × ℚ)

def multipliers (u : Word) : List ℚ := u.map Prod.fst

/-- Most recent step first: translate by h after multiplication by r. -/
def eval (x : ℚ) : Word → ℚ
  | [] => x
  | (r,h)::u => r * eval x u + h

@[simp] theorem eval_zeroWord (x : ℚ) : eval x [] = x := rfl

theorem affine_eval (x : ℚ) (u : Word) :
    eval x u = (multipliers u).prod * x + eval 0 u := by
  induction u with
  | nil => simp [eval,multipliers]
  | cons a u ih =>
    obtain ⟨r,h⟩ := a
    simp only [eval,multipliers,List.map_cons,List.prod_cons]
    rw [ih]
    simp only [multipliers]
    ring

/-- Exact set V_i for each fixed candidate multiplier sequence. -/
def residuals (H : Finset ℚ) : List ℚ → Finset ℚ
  | [] => {0}
  | r::rs => ((residuals H rs) ×ˢ H).image (fun a => r*a.1+a.2)

private theorem residual_member (H : Finset ℚ) (u : Word)
    (hu : ∀ a ∈ u, a.2 ∈ H) : eval 0 u ∈ residuals H (multipliers u) := by
  induction u with
  | nil => simp [residuals,multipliers,eval]
  | cons a u ih =>
    obtain ⟨r,h⟩ := a
    change r * eval 0 u + h ∈ ((residuals H (multipliers u)) ×ˢ H).image _
    refine Finset.mem_image.mpr ⟨(eval 0 u,h),Finset.mem_product.mpr ⟨?_,?_⟩,rfl⟩
    · exact ih (fun a ha => hu a (List.mem_cons_of_mem _ ha))
    · exact hu (r,h) (by simp)

def physicalPairs (H : Finset ℚ) (r : ℚ) (rs : List ℚ) (v : ℚ) :
    Finset (ℚ × ℚ) :=
  ((residuals H rs) ×ˢ H).filter (fun a => r*a.1+a.2=v)

/-- Local guarding merely omits overloaded residual fibers. Every legal
paper history (pruned if ANY residual is overloaded) survives this weaker
guard, which is sufficient for the upper count. -/
noncomputable def guardedBranches (H : Finset ℚ) (cap : Nat) :
    Backwards ℚ ℚ ℚ :=
  fun r rs z => if (physicalPairs H r rs z).card ≤ cap then
    (physicalPairs H r rs z).toList else []

theorem guarded_cap (H : Finset ℚ) (cap : Nat) :
    ∀ r rs z, ((guardedBranches H cap) r rs z).length ≤ cap := by
  intro r rs z
  unfold guardedBranches
  split_ifs with hp
  · simpa using hp
  · simp

def permitted (H : Finset ℚ) (cap : Nat) : List ℚ → Prop
  | [] => True
  | r::rs => permitted H cap rs ∧ ∀ z, (physicalPairs H r rs z).card ≤ cap

/-- The actual previous residual and the actual last shift, recursively. -/
def encode : Word → List (ℚ × ℚ)
  | [] => []
  | (_,h)::u => (eval 0 u,h) :: encode u

private theorem encode_valid (H : Finset ℚ) (cap : Nat) (u : Word)
    (ht : ∀ a ∈ u, a.2 ∈ H) (hp : permitted H cap (multipliers u)) :
    follows (guardedBranches H cap) (multipliers u) (eval 0 u) (encode u) := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    obtain ⟨r,h⟩ := a
    change permitted H cap (multipliers u) ∧
        ∀ z, (physicalPairs H r (multipliers u) z).card ≤ cap at hp
    have hu : ∀ a ∈ u, a.2 ∈ H := fun a ha => ht a (List.mem_cons_of_mem _ ha)
    refine ⟨?_,ih hu hp.1⟩
    change (eval 0 u,h) ∈ guardedBranches H cap r (multipliers u) (r*eval 0 u+h)
    rw [guardedBranches,ite_eq_left (hp.2 _),Finset.mem_toList]
    refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨residual_member H u hu,?_⟩,rfl⟩
    exact ht (r,h) (by simp)

theorem encode_recovers (u v : Word) (hr : multipliers u = multipliers v)
    (he : encode u = encode v) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all [multipliers]
  | cons a u ih =>
    cases v with
    | nil => simp [multipliers] at hr
    | cons b v =>
      obtain ⟨r,h⟩ := a
      obtain ⟨s,j⟩ := b
      change r :: multipliers u = s :: multipliers v at hr
      change (eval 0 u,h) :: encode u = (eval 0 v,j) :: encode v at he
      obtain ⟨hrs,hrtail⟩ := List.cons.inj hr
      obtain ⟨heh,hetail⟩ := List.cons.inj he
      have hh := congrArg Prod.snd heh
      cases hrs
      cases hh
      rw [ih _ hrtail hetail]

/-- At fixed start and end and fixed multiplier list, with the original
reachable-set (nonbad ratio) tests, there are at most cap^k actual words.
This theorem does not assume the path count as an input. -/
theorem affine_fiber_card (H : Finset ℚ) (cap : Nat) (u : Finset Word)
    (x y : ℚ) (rs : List ℚ) (hp : permitted H cap rs)
    (hu : ∀ w ∈ u, multipliers w = rs ∧ eval x w = y ∧
      ∀ a ∈ w, a.2 ∈ H) :
    u.card ≤ cap^rs.length := by
  let z := y - rs.prod*x
  let L := recon (guardedBranches H cap) rs z
  have he : ∀ w ∈ u, encode w ∈ L.toFinset := by
    intro w hw
    obtain ⟨h₁,h₂,h₃⟩ := hu w hw
    rw [affine_eval,h₁] at h₂
    have hz : eval 0 w = z := by dsimp [z]; rw [← h₂]; ring
    have hv := encode_valid H cap w h₃ (by simpa only [h₁] using hp)
    rw [h₁,hz] at hv
    exact List.mem_toFinset.mpr ((mem_recon_iff _ _ _ _).mpr hv)
  have hi : Set.InjOn encode ↑u := by
    intro v hv w hw heq
    exact encode_recovers v w ((hu v hv).1.trans (hu w hw).1.symm) heq
  calc u.card ≤ L.toFinset.card := Finset.card_le_card_of_injOn encode he hi
       _ ≤ L.length := List.toFinset_card_le _
       _ ≤ cap^rs.length := recon_length_le _ _ (guarded_cap H cap) _ _

/-- At fixed x, the sum h forces the new partner y-h; at fixed nonzero
ratio r, multiplication forces y/r. These are exact physical partner
uniqueness constraints, independent of how the groups were obtained. -/
theorem sum_partner_unique {y u v h : ℚ} (hu : u + h = y) (hv : v + h = y) : u = v := by
  exact add_right_cancel (hu.trans hv.symm)

theorem ratio_partner_unique {y u v r : ℚ} (hr : r ≠ 0)
    (hu : r * u = y) (hv : r * v = y) : u = v :=
  mul_left_cancel₀ hr (hu.trans hv.symm)

/-- The physical injection from (ratio, old partner) to (old partner,
new partner) does not identify two different nonzero multipliers. -/
theorem ratio_pair_injOn
    (R D : Finset ℚ) (hR : ∀ r ∈ R, r ≠ 0) (hD : ∀ y ∈ D, y ≠ 0) :
    Set.InjOn (fun a : ℚ × ℚ => (a.2,a.2/a.1)) ↑(R ×ˢ D) := by
  rintro ⟨r,y⟩ ha ⟨s,z⟩ hb hEq
  have ha' := Finset.mem_product.mp (Finset.mem_coe.mp ha)
  have hb' := Finset.mem_product.mp (Finset.mem_coe.mp hb)
  obtain ⟨h₁,h₂⟩ := Prod.mk.inj hEq
  have hr := hR r ha'.1
  have hs := hR s hb'.1
  have hy := hD y ha'.2
  dsimp at h₁ h₂
  subst z
  have h := (div_eq_div_iff hr hs).mp h₂
  have he := mul_left_cancel₀ hy h.symm
  exact Prod.ext he rfl

#print axioms affine_eval
#print axioms guarded_cap
#print axioms encode_recovers
#print axioms affine_fiber_card
#print axioms sum_partner_unique
#print axioms ratio_partner_unique
#print axioms ratio_pair_injOn
end AffineCollision.Residual

namespace AffineCollision.Partner

/-- Full partner ball; the ambient set A is not pruned with the partner bin D. -/
def ball (A R : Finset ℚ) (y : ℚ) : Finset ℚ := A ∩ (R.image (fun r => y*r))

def ratioDegree (D : Finset ℚ) (r : ℚ) : Nat := (D.filter (fun y => y/r ∈ D)).card

private def ratioEdges (R D : Finset ℚ) :
    Finset (ℚ × ℚ) := (R ×ˢ D).filter (fun a => a.2 / a.1 ∈ D)

private def ballEdges (A R D : Finset ℚ) : Finset (ℚ × ℚ) :=
  (D ×ˢ A).filter (fun a => a.2 ∈ ball A R a.1)

private theorem ratio_card (R D : Finset ℚ) :
    (ratioEdges R D).card = ∑ r ∈ R, ratioDegree D r := by
  have hm : Set.MapsTo Prod.fst (↑(ratioEdges R D) : Set (ℚ × ℚ)) (R : Set ℚ) := by
    intro a ha
    exact (Finset.mem_product.mp (Finset.mem_filter.mp (Finset.mem_coe.mp ha)).1).1
  rw [Finset.card_eq_sum_card_fiberwise hm]
  apply Finset.sum_congr rfl
  intro r hr
  apply Finset.card_bij (fun a _ => a.2)
  · intro a ha
    have h := Finset.mem_filter.mp ha
    have h' := Finset.mem_filter.mp h.1
    exact Finset.mem_filter.mpr ⟨(Finset.mem_product.mp h'.1).2, by simpa [h.2] using h'.2⟩
  · intro a ha b hb heq
    have h1 := (Finset.mem_filter.mp ha).2
    have h2 := (Finset.mem_filter.mp hb).2
    exact Prod.ext (h1.trans h2.symm) heq
  · intro y hy
    obtain ⟨hyD,hydiv⟩ := Finset.mem_filter.mp hy
    refine ⟨(r,y), ?_,rfl⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
      ⟨Finset.mem_product.mpr ⟨hr,hyD⟩,hydiv⟩,rfl⟩

private theorem balls_card (A R D : Finset ℚ) :
    (ballEdges A R D).card = ∑ y ∈ D, (ball A R y).card := by
  have hm : Set.MapsTo Prod.fst (↑(ballEdges A R D) : Set (ℚ × ℚ)) (D : Set ℚ) := by
    intro a ha
    exact (Finset.mem_product.mp (Finset.mem_filter.mp (Finset.mem_coe.mp ha)).1).1
  rw [Finset.card_eq_sum_card_fiberwise hm]
  apply Finset.sum_congr rfl
  intro y hy
  apply Finset.card_bij (fun a _ => a.2)
  · intro a ha
    obtain ⟨ha',heq⟩ := Finset.mem_filter.mp ha
    simpa [heq] using (Finset.mem_filter.mp ha').2
  · intro a ha b hb heq
    exact Prod.ext ((Finset.mem_filter.mp ha).2.trans (Finset.mem_filter.mp hb).2.symm) heq
  · intro v hv
    have hvA := (Finset.mem_inter.mp hv).1
    refine ⟨(y,v), ?_,rfl⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
      ⟨Finset.mem_product.mpr ⟨hy,hvA⟩,hv⟩,rfl⟩

/-- The sum of actual surviving product-partner multiplicities is controlled
by full original balls, even though membership of the new partner was tested
against the restricted bin D. -/
theorem ratio_degree_sum (A R D : Finset ℚ) (hDA : D ⊆ A)
    (hR : ∀ r ∈ R, r ≠ 0) (hD : ∀ y ∈ D, y ≠ 0)
    (hInv : ∀ r ∈ R, r⁻¹ ∈ R) :
    ∑ r ∈ R, ratioDegree D r ≤ ∑ y ∈ D, (ball A R y).card := by
  rw [← ratio_card, ← balls_card]
  apply Finset.card_le_card_of_injOn (fun a : ℚ × ℚ => (a.2,a.2/a.1))
  · intro a ha
    obtain ⟨ha0,ha1⟩ := Finset.mem_filter.mp ha
    obtain ⟨haR,haD⟩ := Finset.mem_product.mp ha0
    have hx : a.2/a.1 ∈ A := hDA ha1
    refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨haD,hx⟩,Finset.mem_inter.mpr ⟨hx,?_⟩⟩
    exact Finset.mem_image.mpr ⟨a.1⁻¹,hInv _ haR,(div_eq_mul_inv _ _).symm⟩
  · intro a ha b hb he
    have ha' := (Finset.mem_filter.mp (Finset.mem_coe.mp ha)).1
    have hb' := (Finset.mem_filter.mp (Finset.mem_coe.mp hb)).1
    exact AffineCollision.Residual.ratio_pair_injOn R D hR hD ha' hb' he

theorem ratio_degree_mass_cap (A R D : Finset ℚ) (hDA : D ⊆ A)
    (hR : ∀ r ∈ R, r ≠ 0) (hD : ∀ y ∈ D, y ≠ 0)
    (hInv : ∀ r ∈ R, r⁻¹ ∈ R) (U : Nat) (hupper : ∀ y ∈ D, (ball A R y).card ≤ U) :
    ∑ r ∈ R, ratioDegree D r ≤ D.card * U := by
  calc
    _ ≤ ∑ y ∈ D, (ball A R y).card := ratio_degree_sum A R D hDA hR hD hInv
    _ ≤ ∑ y ∈ D, U := Finset.sum_le_sum hupper
    _ = _ := by simp

/-- Maximal pairwise disjoint nonempty full balls from the selected bin.
Every partner in that bin shares a real point with one selected center. -/
theorem full_ball_centers (A R D : Finset ℚ) (hDA : D ⊆ A) (hOne : 1 ∈ R) :
    ∃ C : Finset ℚ, C ⊆ D ∧ (C : Set ℚ).PairwiseDisjoint (ball A R) ∧
      ∀ y ∈ D, ∃ c ∈ C, ∃ z, z ∈ ball A R y ∧ z ∈ ball A R c := by
  classical
  let families := D.powerset.filter (fun (C : Finset ℚ) => (C : Set ℚ).PairwiseDisjoint (ball A R))
  have hne : families.Nonempty := by
    refine ⟨∅,Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.empty_subset _),?_⟩⟩
    intro a ha
    simp at ha
  obtain ⟨C,hC,hmax⟩ := Finset.exists_max_image families Finset.card hne
  obtain ⟨hCD,hdis⟩ := Finset.mem_filter.mp hC
  have hCD' := Finset.mem_powerset.mp hCD
  refine ⟨C,hCD',hdis,?_⟩
  intro y hy
  apply Classical.byContradiction
  intro hnone
  have hyy : y ∈ ball A R y := by
    refine Finset.mem_inter.mpr ⟨hDA hy,Finset.mem_image.mpr ⟨1,hOne,?_⟩⟩
    simp
  have hno : y ∉ C := fun hyC => hnone ⟨y,hyC,y,hyy,hyy⟩
  have hcross : ∀ c ∈ C, Disjoint (ball A R y) (ball A R c) := by
    intro c hc
    exact Finset.disjoint_left.mpr (fun z hz hc' => hnone ⟨c,hc,z,hz,hc'⟩)
  have hc' : insert y C ∈ families := by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_powerset.mpr (fun c hc => ?_),?_⟩
    · rcases Finset.mem_insert.mp hc with he|hc
      · exact he ▸ hy
      · exact hCD' hc
    · intro a ha b hb hne
      rcases Finset.mem_insert.mp (Finset.mem_coe.mp ha) with haa|haa <;>
      rcases Finset.mem_insert.mp (Finset.mem_coe.mp hb) with hbb|hbb
      · exact False.elim (hne (haa.trans hbb.symm))
      · subst a
        exact hcross b hbb
      · subst b
        exact (hcross a haa).symm
      · exact hdis haa hbb hne
  have hh := hmax (insert y C) hc'
  rw [Finset.card_insert_of_notMem hno] at hh
  omega

/-- `C.card * L ≤ A.card` is the exact finite disjoint-ball budget. -/
theorem centers_card_bound (A R C : Finset ℚ) (L : Nat)
    (hdis : (C : Set ℚ).PairwiseDisjoint (ball A R))
    (hmin : ∀ c ∈ C, L ≤ (ball A R c).card) :
    C.card * L ≤ A.card := by
  have hs : C.biUnion (ball A R) ⊆ A := by
    intro x hx
    obtain ⟨c,hc,hx'⟩ := Finset.mem_biUnion.mp hx
    exact (Finset.mem_inter.mp hx').1
  calc
    _ = ∑ c ∈ C, L := by simp [Nat.mul_comm]
    _ ≤ ∑ c ∈ C, (ball A R c).card := Finset.sum_le_sum hmin
    _ = (C.biUnion (ball A R)).card := (Finset.card_biUnion hdis).symm
    _ ≤ A.card := Finset.card_le_card hs

def products (R : Finset ℚ) : Finset ℚ := (R ×ˢ R).image (fun a => a.1*a.2)

/-- A witnessed overlap gives the actual quotient of two native popular
ratios. Thus assigned gauge values really normalize all partner endpoints. -/
theorem overlap_normalizes (A R : Finset ℚ) (y c z : ℚ) (hc : c ≠ 0)
    (hR : ∀ r ∈ R, r ≠ 0) (hInv : ∀ r ∈ R, r⁻¹ ∈ R)
    (hy : z ∈ ball A R y) (hz : z ∈ ball A R c) :
    y/c ∈ products R := by
  obtain ⟨u,hu,heu⟩ := Finset.mem_image.mp (Finset.mem_inter.mp hy).2
  obtain ⟨v,hv,hev⟩ := Finset.mem_image.mp (Finset.mem_inter.mp hz).2
  have hquot : y/c = v/u := (div_eq_div_iff hc (hR _ hu)).mpr
    (by simpa [mul_comm] using heu.trans hev.symm)
  exact Finset.mem_image.mpr ⟨(v,u⁻¹),Finset.mem_product.mpr ⟨hv,hInv _ hu⟩,
    by simpa [div_eq_mul_inv] using hquot.symm⟩

#print axioms ratio_degree_mass_cap
#print axioms full_ball_centers
#print axioms centers_card_bound
#print axioms overlap_normalizes
end AffineCollision.Partner

