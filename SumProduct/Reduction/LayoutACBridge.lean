import SumProduct.AffineCollision.Definitions
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Indexed layout extraction directly for the rational AC types. -/
namespace AffineCollision.LayoutIndexed
open scoped BigOperators

private theorem finite_fresh {α : Type} [DecidableEq α] (S : Finset (α×α)) (used : Finset α)
    (hl : Set.InjOn Prod.fst (S : Set (α×α))) (hr : Set.InjOn Prod.snd (S : Set (α×α)))
    (hlarge : 2*used.card < S.card) :
    ∃ a ∈ S, a.1 ∉ used ∧ a.2 ∉ used := by
  let L := S.filter (fun a => a.1 ∈ used)
  let R := S.filter (fun a => a.2 ∈ used)
  have hcL : L.card ≤ used.card := by
    refine Finset.card_le_card_of_injOn Prod.fst
      (fun a ha => (Finset.mem_filter.mp ha).2) ?_
    intro a ha b hb h
    exact hl (Finset.mem_filter.mp (Finset.mem_coe.mp ha)).1
      (Finset.mem_filter.mp (Finset.mem_coe.mp hb)).1 h
  have hcR : R.card ≤ used.card := by
    refine Finset.card_le_card_of_injOn Prod.snd
      (fun a ha => (Finset.mem_filter.mp ha).2) ?_
    intro a ha b hb h
    exact hr (Finset.mem_filter.mp (Finset.mem_coe.mp ha)).1
      (Finset.mem_filter.mp (Finset.mem_coe.mp hb)).1 h
  by_contra hnone
  have hs : S ⊆ L ∪ R := by
    intro a ha
    by_cases h : a.1 ∈ used
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_filter.mpr ⟨ha,h⟩))
    · have h' : a.2 ∈ used := Classical.byContradiction (fun h' => hnone ⟨a,ha,h,h'⟩)
      exact Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨ha,h'⟩))
  have hh := (Finset.card_le_card hs).trans (Finset.card_union_le L R)
  omega

private abbrev CP (n : Nat) (α : Type) := Fin n × (α × α)

private def side {α : Type} (p : α×α) (b : Bool) : α := if b then p.2 else p.1

private def endKey {n : Nat} {α : Type} (a : CP n α × Bool) : α :=
  side a.1.2 a.2

private def rowCount {n : Nat} {α : Type} (S : Finset (CP n α)) (i : Fin n) : Nat :=
  (S.filter (fun a => a.1 = i)).card

private def eligible {n : Nat} {α : Type} [DecidableEq α]
    (src : Fin n → Finset (α×α)) : Finset (CP n α) :=
  Finset.univ.biUnion (fun i => (src i).image (fun a => (i,a)))

private theorem mem_eligible {n : Nat} {α : Type} [DecidableEq α]
    (src : Fin n → Finset (α×α)) (a : CP n α) :
    a ∈ eligible src ↔ a.2 ∈ src a.1 := by
  constructor
  · intro h
    obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp h
    obtain ⟨b,hb,he⟩ := Finset.mem_image.mp hi
    cases he
    exact hb
  · intro h
    exact Finset.mem_biUnion.mpr ⟨a.1,Finset.mem_univ _,Finset.mem_image.mpr ⟨a.2,h,Prod.eta a⟩⟩

private def uses {n : Nat} {α : Type} [DecidableEq α] (S : Finset (CP n α)) : Finset α :=
  (S ×ˢ (Finset.univ : Finset Bool)).image endKey

private def clean {n : Nat} {α : Type} (S : Finset (CP n α)) : Prop :=
  Set.InjOn endKey (↑(S ×ˢ (Finset.univ : Finset Bool)) : Set (CP n α × Bool))

private theorem used_mem {n : Nat} {α : Type} [DecidableEq α]
    {S : Finset (CP n α)} {p : CP n α} (hp : p ∈ S) (b : Bool) :
    endKey (p,b) ∈ uses S := by
  exact Finset.mem_image.mpr ⟨(p,b),Finset.mem_product.mpr ⟨hp,Finset.mem_univ b⟩,rfl⟩

private theorem clean_insert {n : Nat} {α : Type} [DecidableEq α]
    (S : Finset (CP n α)) (p : CP n α)
    (hs : clean S) (hxy : p.2.1 ≠ p.2.2)
    (hnew : ∀ b : Bool, endKey (p,b) ∉ uses S) :
    clean (insert p S) := by
  rintro ⟨a,u⟩ ha ⟨b,v⟩ hb he
  have hA := (Finset.mem_product.mp (Finset.mem_coe.mp ha)).1
  have hB := (Finset.mem_product.mp (Finset.mem_coe.mp hb)).1
  rcases Finset.mem_insert.mp hA with rfl|haS <;>
  rcases Finset.mem_insert.mp hB with rfl|hbS
  · cases u <;> cases v
    · rfl
    · exact (hxy (by simpa [endKey,side] using he)).elim
    · exact (hxy (by simpa [endKey,side] using he.symm)).elim
    · rfl
  · exact (hnew u (he.symm ▸ used_mem hbS v)).elim
  · exact (hnew v (he ▸ used_mem haS u)).elim
  · exact hs (Finset.mem_product.mpr ⟨haS,Finset.mem_univ _⟩)
      (Finset.mem_product.mpr ⟨hbS,Finset.mem_univ _⟩) he

private theorem exact_counts {n q : Nat} {α : Type} [DecidableEq α]
    (src : Fin n → Finset (α×α))
    (hl : ∀ i, Set.InjOn Prod.fst ((src i) : Set (α×α))) (hr : ∀ i, Set.InjOn Prod.snd ((src i) : Set (α×α)))
    (hno : ∀ i a, a ∈ src i → a.1 ≠ a.2)
    (hlarge : ∀ i, 4*q*n < (src i).card) :
    ∃ S : Finset (CP n α), S ⊆ eligible src ∧ clean S ∧ ∀ i, rowCount S i = q := by
  classical
  let F := (eligible src).powerset.filter (fun S =>
    clean S ∧ ∀ i, rowCount S i ≤ q)
  have hF : F.Nonempty := by
    refine ⟨∅,Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.empty_subset _),?_⟩⟩
    constructor
    · intro a ha
      simp at ha
    · intro i
      simp [rowCount]
  obtain ⟨S,hS,hmax⟩ := Finset.exists_max_image F Finset.card hF
  obtain ⟨hsub,hclean,hrow⟩ := Finset.mem_filter.mp hS
  have hsub' := Finset.mem_powerset.mp hsub
  refine ⟨S,hsub',hclean,?_⟩
  intro i
  apply Nat.le_antisymm (hrow i)
  apply Classical.byContradiction
  intro hnot
  have hQ : rowCount S i < q := by omega
  have hcard : S.card ≤ n*q := by
    rw [Finset.card_eq_sum_card_fiberwise (f := Prod.fst) (t := (Finset.univ : Finset (Fin n)))
      (fun _ _ => Finset.mem_univ _)]
    calc
      _ ≤ ∑ j : Fin n, q := Finset.sum_le_sum (fun j _ => hrow j)
      _ = _ := by simp
  have hused : (uses S).card ≤ (n*q)*2 := by
    calc
      _ ≤ (S ×ˢ (Finset.univ : Finset Bool)).card := Finset.card_image_le
      _ = S.card * 2 := by simp
      _ ≤ _ := Nat.mul_le_mul_right _ hcard
  have hallow : 2*(uses S).card < (src i).card := by
    have hh := hlarge i
    have he : 4*q*n = 2*((n*q)*2) := by ac_rfl
    rw [he] at hh
    omega
  obtain ⟨a,ha,hleft,hright⟩ := finite_fresh (src i) (uses S) (hl i) (hr i) hallow
  let p : CP n α := (i,a)
  have hfresh : ∀ b : Bool, endKey (p,b) ∉ uses S := by
    intro b
    cases b
    · exact hleft
    · exact hright
  have hp : p ∉ S := fun h => hfresh false (used_mem h false)
  have ha' : p ∈ eligible src := (mem_eligible src p).mpr ha
  have hnewS : insert p S ∈ F := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (fun z hz => ?_),?_⟩
    · rcases Finset.mem_insert.mp hz with he|hz
      · exact he ▸ ha'
      · exact hsub' hz
    · refine ⟨clean_insert S p hclean (hno i a ha) hfresh,?_⟩
      intro j
      dsimp [rowCount]
      rw [Finset.filter_insert]
      by_cases hj : p.1 = j
      · rw [ite_eq_left hj, Finset.card_insert_of_notMem]
        · change i = j at hj
          subst j
          exact Nat.succ_le_of_lt hQ
        · intro hmp
          exact hp (Finset.mem_filter.mp hmp).1
      · rw [ite_eq_right hj]
        exact hrow j
  have hc := hmax (insert p S) hnewS
  rw [Finset.card_insert_of_notMem hp] at hc
  omega

/-- Fin-indexed exact selections, with a single tagged endpoint injection. -/
theorem pack {n q : Nat} {α : Type} [DecidableEq α]
    (src : Fin n → Finset (α×α))
    (hl : ∀ i, Set.InjOn Prod.fst ((src i) : Set (α×α))) (hr : ∀ i, Set.InjOn Prod.snd ((src i) : Set (α×α)))
    (hno : ∀ i a, a ∈ src i → a.1 ≠ a.2)
    (hlarge : ∀ i, 4*q*n < (src i).card) :
    ∃ a : Fin n × Fin q → α×α,
      (∀ j, a j ∈ src j.1) ∧ Function.Injective (Sum.elim
        (fun j : Fin n × Fin q => (a j).1) (fun j : Fin n × Fin q => (a j).2) :
        (Fin n × Fin q) ⊕ (Fin n × Fin q) → α) := by
  classical
  obtain ⟨S,hsub,hclean,hcard⟩ := exact_counts src hl hr hno hlarge
  let fiber (i : Fin n) := S.filter (fun a => a.1 = i)
  let e (i : Fin n) : Fin q ≃ ↥(fiber i) :=
    (Fintype.equivFinOfCardEq (by simpa [fiber,rowCount] using hcard i)).symm
  let chosen (a : Fin n × Fin q) : CP n α := (e a.1 a.2).1
  have hmem (a) : chosen a ∈ S := (Finset.mem_filter.mp (e a.1 a.2).2).1
  have hidx (a) : (chosen a).1 = a.1 := (Finset.mem_filter.mp (e a.1 a.2).2).2
  have hinj : Function.Injective chosen := by
    rintro ⟨i,k⟩ ⟨j,l⟩ h
    have hij := congrArg Prod.fst h
    rw [hidx,hidx] at hij
    change i = j at hij
    subst j
    have he : e i k = e i l := Subtype.ext h
    exact Prod.ext rfl ((e i).injective he)
  refine ⟨fun a => (chosen a).2, ?_, ?_⟩
  · intro a
    have he := (mem_eligible src (chosen a)).mp (hsub (hmem a))
    simpa only [hidx] using he
  · intro a b hab
    let enc : ((Fin n × Fin q) ⊕ (Fin n × Fin q)) → CP n α × Bool :=
      Sum.elim (fun x => (chosen x,false)) (fun x => (chosen x,true))
    have henc (j) : enc j ∈ S ×ˢ (Finset.univ : Finset Bool) := by
      cases j with
      | inl a => exact Finset.mem_product.mpr ⟨hmem a,Finset.mem_univ _⟩
      | inr a => exact Finset.mem_product.mpr ⟨hmem a,Finset.mem_univ _⟩
    have hen (j) : endKey (enc j) =
        Sum.elim (fun j => (chosen j).2.1) (fun j => (chosen j).2.2) j := by
      cases j <;> rfl
    have he := hclean (henc a) (henc b) ((hen a).trans (hab.trans (hen b).symm))
    cases a <;> cases b <;> simp only [enc,Sum.elim_inl,Sum.elim_inr,Prod.mk.injEq] at he
    · exact congrArg Sum.inl (hinj he.1)
    · cases he.2
    · cases he.2
    · exact congrArg Sum.inr (hinj he.1)

end AffineCollision.LayoutIndexed
namespace AffineCollision.LayoutIndexed
open AffineCollision

/-- Instantiates the original Shifts structure with the exact addressed law
and with the supplied endpoint gauge assignment, retaining source membership. -/
theorem shifts_layout {n b : ℕ} (h : Fin n → ℚ) (src : Fin n → Finset (ℚ×ℚ))
    (hNe : ∀ i, h i ≠ 0) (hInj : Function.Injective h)
    (hline : ∀ i a, a ∈ src i → a.2 = a.1 + h i)
    (hpositive : ∀ i a, a ∈ src i → 0 < a.1 ∧ 0 < a.2)
    (hlarge : ∀ i, 8*b*n^3 < (src i).card) (hb : 1 ≤ b)
    (gauge : Fin b → ℚ) (hgauge : ∀ j, 0 < gauge j) (assign : ℚ → Fin b) :
    ∃ X : ShiftsLayout n b, X.shift = h ∧ X.gauge = gauge ∧
      ∀ a, (X.x a,X.y a) ∈ src a.1 ∧
        X.leftGauge a = assign (X.x a) ∧ X.rightGauge a = assign (X.y a) := by
  have hl (i) : Set.InjOn Prod.fst ((src i) : Set (ℚ×ℚ)) := by
    intro a ha b hb' he
    have h₁ := hline i a ha
    have h₂ := hline i b hb'
    exact Prod.ext he (by linarith)
  have hr (i) : Set.InjOn Prod.snd ((src i) : Set (ℚ×ℚ)) := by
    intro a ha b hb' he
    have h₁ := hline i a ha
    have h₂ := hline i b hb'
    exact Prod.ext (by linarith) he
  have hno : ∀ i a, a ∈ src i → a.1 ≠ a.2 := by
    intro i a ha he
    have h₁ := hline i a ha
    apply hNe i
    linarith
  have hs : ∀ i, 4*(b*n^2)*n < (src i).card := by
    intro i
    have eq : 4*(b*n^2)*n = 4*b*n^3 := by ring
    rw [eq]
    exact lt_of_le_of_lt (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right b (by decide : 4 ≤ 8))) (hlarge i)
  obtain ⟨pick,hp,hinj⟩ := pack src hl hr hno hs
  let X : ShiftsLayout n b :=
    { shift := h
      x := (fun a => (pick a).1)
      y := (fun a => (pick a).2)
      gauge := gauge
      leftGauge := (fun a => assign (pick a).1)
      rightGauge := (fun a => assign (pick a).2)
      gauges_nonempty := hb
      shift_ne_zero := hNe
      shift_injective := hInj
      x_pos := fun a => (hpositive a.1 (pick a) (hp a)).1
      y_pos := fun a => (hpositive a.1 (pick a) (hp a)).2
      gauge_pos := hgauge
      endpoints_injective := hinj
      on_shift := fun a => hline a.1 (pick a) (hp a) }
  exact ⟨X,rfl,rfl,fun a => ⟨hp a,rfl,rfl⟩⟩

private def tagAxes (z : ℚ×ℚ) : (Sum ℚ ℚ) × (Sum ℚ ℚ) :=
  (Sum.inl z.1,Sum.inr z.2)

private theorem tagAxes_inj : Function.Injective tagAxes := by
  rintro ⟨x₁,y₁⟩ ⟨x₂,y₂⟩ h
  simp only [tagAxes,Prod.mk.injEq,Sum.inl.injEq,Sum.inr.injEq] at h
  exact Prod.ext h.1 h.2

/-- Instantiates the original Slopes structure over the rationals, with
separate global x- and y-injectivity and all selected pairs in their input row.
No rescaling or conversion of the actual physical law is needed. -/
theorem slopes_layout {n : ℕ} (r c : Fin n → ℚ) (src : Fin n → Finset (ℚ×ℚ))
    (hpos : ∀ i, 0 < r i) (hInj : Function.Injective r)
    (hline : ∀ i a, a ∈ src i → a.2 = r i * a.1 + c i)
    (hlarge : ∀ i, 4*n^3 < (src i).card) :
    ∃ X : SlopesLayout n, X.slope = r ∧ X.intercept = c ∧
      ∀ a, (X.x a,X.y a) ∈ src a.1 := by
  classical
  let tagged (i : Fin n) : Finset ((Sum ℚ ℚ) × (Sum ℚ ℚ)) := (src i).image tagAxes
  have hl (i) : Set.InjOn Prod.fst (tagged i : Set ((Sum ℚ ℚ) × (Sum ℚ ℚ))) := by
    intro a ha b hb he
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp ha)
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hb)
    have he' : u.1 = v.1 := Sum.inl.inj he
    have hy : u.2 = v.2 := by rw [hline i u hu,hline i v hv,he']
    exact congrArg tagAxes (Prod.ext he' hy)
  have hr (i) : Set.InjOn Prod.snd (tagged i : Set ((Sum ℚ ℚ) × (Sum ℚ ℚ))) := by
    intro a ha b hb he
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp ha)
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hb)
    have he' : u.2 = v.2 := Sum.inr.inj he
    rw [hline i u hu,hline i v hv] at he'
    have hx : u.1 = v.1 := mul_left_cancel₀ (ne_of_gt (hpos i)) (add_right_cancel he')
    have hy : u.2 = v.2 := by rw [hline i u hu,hline i v hv,hx]
    exact congrArg tagAxes (Prod.ext hx hy)
  have hno : ∀ i a, a ∈ tagged i → a.1 ≠ a.2 := by
    intro i a ha
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp ha
    simp [tagAxes]
  have hs : ∀ i, 4*(n^2)*n < (tagged i).card := by
    intro i
    change 4*(n^2)*n < ((src i).image tagAxes).card
    rw [Finset.card_image_of_injective _ tagAxes_inj]
    simpa [pow_succ,Nat.mul_assoc] using hlarge i
  obtain ⟨pick,hp,hi⟩ := pack tagged hl hr hno hs
  let raw (a : Addr n (n^2)) := Classical.choose (Finset.mem_image.mp (hp a))
  have hraw (a) : raw a ∈ src a.1 ∧ tagAxes (raw a) = pick a :=
    Classical.choose_spec (Finset.mem_image.mp (hp a))
  have hx : Function.Injective (fun a => (raw a).1) := by
    intro a b hab
    have he : (pick a).1 = (pick b).1 := by
      rw [← (hraw a).2,← (hraw b).2]
      simp [tagAxes,hab]
    exact Sum.inl.inj (hi (a₁ := Sum.inl a) (a₂ := Sum.inl b) he)
  have hy : Function.Injective (fun a => (raw a).2) := by
    intro a b hab
    have he : (pick a).2 = (pick b).2 := by
      rw [← (hraw a).2,← (hraw b).2]
      simp [tagAxes,hab]
    exact Sum.inr.inj (hi (a₁ := Sum.inr a) (a₂ := Sum.inr b) he)
  let X : SlopesLayout n :=
    { slope := r
      intercept := c
      x := (fun a => (raw a).1)
      y := (fun a => (raw a).2)
      slope_pos := hpos
      slope_injective := hInj
      x_injective := hx
      y_injective := hy
      on_line := fun a => hline a.1 (raw a) (hraw a).1 }
  exact ⟨X,rfl,rfl,fun a => (hraw a).1⟩

#print axioms pack
#print axioms shifts_layout
#print axioms slopes_layout
end AffineCollision.LayoutIndexed

