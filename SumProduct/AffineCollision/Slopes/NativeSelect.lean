import SumProduct.AffineCollision.Slopes.NativeRead
import SumProduct.AffineCollision.Slopes.RecordSelection

/-! Spectral representatives from one stopped prefix have distinct next
keys. Sparse native exception codes, not a valuation answer oracle, pay for
the near relation. The same catalogue prices oriented separations and gives
ordered quotient tests on all points of later exact cells. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Digits

noncomputable section

abbrev NativeCode := Finset Token × Bool

def nativeCatalogue (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (j : ℕ) :
    Finset NativeCode := H.selections Δ F j ×ˢ (univ : Finset Bool)

def nativeLow (H : Table) (Δ : ℚ → Plane) (A : Finset ℚ) (r : NativeCode) : Finset ℚ :=
  A.filter (Low Δ H.row (domain r.1) r.2 (threshold r.1 r.2))

def nativeHigh (H : Table) (Δ : ℚ → Plane) (A : Finset ℚ) (r : NativeCode) : Finset ℚ :=
  A.filter fun b => ∀ l ∈ domain r.1, threshold r.1 r.2 l ≤
    padicValRat (H.row l).p (witness Δ r.2 b)

def nativeNear (H : Table) (Δ : ℚ → Plane) (A : Finset ℚ) (j : ℕ) (b : ℚ) : Finset ℚ :=
  A.filter fun i => ∀ s : Bool,
    (H.gap Δ j s i b).card < H.q ∧ (H.gap Δ j s b i).card < H.q

def codeCount (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (j : ℕ) :=
  (codes (H.tokens Δ F j) (4*H.q)).card

theorem catalogue_card_le (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (j : ℕ) :
    (nativeCatalogue H Δ F j).card ≤ 2 * codeCount H Δ F j := by
  unfold nativeCatalogue codeCount
  rw [card_product, card_univ, Fintype.card_bool, Nat.mul_comm]
  exact Nat.mul_le_mul_left _ (card_filter_le _ _)

theorem code_count_cheap {H : Table} {Δ : ℚ → Plane} {F : Finset ℚ}
    {d j : ℕ} {Q U : ℝ} (hc : H.Cheap Δ F d Q U) (hj : j < d) :
    (codeCount H Δ F j : ℝ) ≤ U :=
  hc.few j hj

theorem nativeCatalogue_spec {H : Table} {Δ : ℚ → Plane} {F : Finset ℚ} {j : ℕ}
    {r : NativeCode} (hr : r ∈ nativeCatalogue H Δ F j) :
    domain r.1 ⊆ H.block j ∧ H.q ≤ (domain r.1).card :=
  (mem_filter.mp (mem_product.mp hr).1).2

theorem nativeNear_card {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {d t j : ℕ} {C c : ℝ}
    (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hp : Positive F) (hfit : ∀ i ∈ F, Fit Δ i)
    (hAF : A ⊆ F) (hkey : H.Fixed A j)
    (hinj : Set.InjOn (H.key (j+1)) (A : Set ℚ)) {b : ℚ} (hb : b ∈ A) :
    (nativeNear H Δ A j b).card ≤ codeCount H Δ F j := by
  apply card_le_card_of_injOn (H.nearCode Δ j b)
  · intro i hi
    have hm := mem_filter.mp hi
    refine mem_filter.mpr ⟨mem_powerset.mpr (H.code_sub Δ (hAF hm.1) exception_sub),?_⟩
    apply card_image_le.trans
    unfold exceptional
    apply (card_union_le _ _).trans
    apply (Nat.add_le_add (card_union_le _ _) (card_union_le _ _)).trans
    have ht := hm.2 true
    have hf := hm.2 false
    omega
  · intro i hi v hvi he
    have hi' := (mem_filter.mp hi).1
    have hv' := (mem_filter.mp hvi).1
    exact hinj hi' hv' (hv.step j hj i (hAF hi') v (hAF hv') (hkey i hi' v hv')
      (near_agree hp hfit (hAF hi') (hAF hv') (hAF hb) he))

theorem native_gap_separates {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {j : ℕ} {i b : ℚ} (hAF : A ⊆ F) (hi : i ∈ A) (hb : b ∈ A)
    (s : Bool) (hg : H.q ≤ (H.gap Δ j s i b).card) :
    ∃ r ∈ nativeCatalogue H Δ F j,
      i ∈ nativeLow H Δ A r ∧ b ∈ nativeHigh H Δ A r := by
  obtain ⟨I,hI,hsize⟩ := exists_subset_card_eq hg
  have hI' : I ⊆ H.block j := hI.trans (filter_subset _ _)
  let A' := H.code Δ b I
  have hdom : domain A' = I := H.code_domain Δ b I
  have hA : A' ∈ H.selections Δ F j := by
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_powerset.mpr (H.code_sub Δ (hAF hb) hI'),?_⟩,?_⟩
    · exact card_image_le.trans (by omega)
    · rw [hdom,hsize]
      exact ⟨hI',le_rfl⟩
  refine ⟨(A',s),mem_product.mpr ⟨hA,mem_univ s⟩,
    mem_filter.mpr ⟨hi,?_⟩, mem_filter.mpr ⟨hb,?_⟩⟩
  · intro l hl
    have hl' : l ∈ I := hdom ▸ (show l ∈ domain A' from hl)
    change _ ≤ threshold (H.code Δ b I) s l
    rw [H.code_threshold Δ b s hl']
    exact (mem_filter.mp (hI hl')).2
  · intro l hl
    have hl' : l ∈ I := hdom ▸ (show l ∈ domain A' from hl)
    change threshold (H.code Δ b I) s l ≤ _
    rw [H.code_threshold Δ b s hl']

theorem not_near_native_split {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {j : ℕ} {i b : ℚ} (hAF : A ⊆ F) (hi : i ∈ A) (hb : b ∈ A)
    (hn : i ∉ nativeNear H Δ A j b) :
    ∃ r ∈ nativeCatalogue H Δ F j,
      (b ∈ nativeLow H Δ A r ∧ i ∈ nativeHigh H Δ A r) ∨
      (i ∈ nativeLow H Δ A r ∧ b ∈ nativeHigh H Δ A r) := by
  have hnf : ¬∀ s : Bool, (H.gap Δ j s i b).card < H.q ∧
      (H.gap Δ j s b i).card < H.q :=
    fun h => hn (mem_filter.mpr ⟨hi,h⟩)
  obtain ⟨s,hs⟩ := not_forall.mp hnf
  have hh : H.q ≤ (H.gap Δ j s i b).card ∨ H.q ≤ (H.gap Δ j s b i).card := by
    by_cases h : (H.gap Δ j s i b).card < H.q
    · exact Or.inr (le_of_not_gt (fun h' => hs ⟨h,h'⟩))
    · exact Or.inl (le_of_not_gt h)
  rcases hh with hs|hs
  · obtain ⟨r,hr,he⟩ := native_gap_separates hAF hi hb s hs
    exact ⟨r,hr,Or.inr he⟩
  · obtain ⟨r,hr,he⟩ := native_gap_separates hAF hb hi s hs
    exact ⟨r,hr,Or.inl he⟩

theorem native_low_high_disjoint {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {j : ℕ} (hq : 0 < H.q) {r : NativeCode} (hr : r ∈ nativeCatalogue H Δ F j) :
    Disjoint (nativeLow H Δ A r) (nativeHigh H Δ A r) := by
  rw [Finset.disjoint_left]
  intro i hi hh
  have hi' := (mem_filter.mp hi).2
  have hh' := (mem_filter.mp hh).2
  obtain ⟨l,hl⟩ := card_pos.mp (hq.trans_le (nativeCatalogue_spec hr).2)
  have hlo := hi' l hl
  have hhi := hh' l hl
  have hw := width_pos (H.row l)
  omega



/-- Correct order of choices: the block count is fixed from the local
alphabet bound and the full catalogue cost first. The sparse code limit ν
may then be chosen after d, and β before any native table is sampled. -/
theorem native_cheap_scales_with_cost (K : ℕ) {B ell : ℝ} (hB : 0 < B) (hell : 0 < ell) :
    ∃ d : ℕ, 1 ≤ d ∧ (K:ℝ)*B ≤ ell*d ∧ ∀ ν : ℝ, 0 < ν →
      ∃ β : ℝ, 0 < β ∧
        ∀ (n : ℕ), 1 < (n:ℝ) →
          ∀ (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (a : ℝ),
            H.Budget d n B a β → H.Limited Δ F d K →
            H.Cheap Δ F d ((n:ℝ)^ell) ((n:ℝ)^ν) := by
  obtain ⟨d,hd⟩ := exists_nat_gt ((K:ℝ)*B/ell)
  have hd0 : 0 < d := Nat.cast_pos.mp ((div_nonneg (by positivity) hell.le).trans_lt hd)
  have hKB : (K:ℝ)*B ≤ ell*d := by
    simpa [mul_comm ell] using ((div_lt_iff₀ hell).mp hd).le
  refine ⟨d,hd0,hKB,?_⟩
  intro ν hν
  obtain ⟨β,hβ,hc⟩ := cheap_codes (α := Token) hell hν
  refine ⟨β,hβ,?_⟩
  intro n hn H Δ F a hb hlim
  have hlog := (Real.logb_pos (by norm_num : (1:ℝ) < 2) hn).le
  have ht (j : ℕ) (hj : j < d) :
      ((H.tokens Δ F j).card:ℝ) ≤ ell*Real.logb 2 n := by
    have hc' : ((H.tokens Δ F j).card:ℝ) ≤ (H.block j).card * (K:ℝ) := by
      exact_mod_cast token_count hlim hj
    apply hc'.trans
    apply le_of_mul_le_mul_left _ (Nat.cast_pos.mpr hd0 : (0:ℝ) < d)
    calc
      _ = (K:ℝ)*((d:ℝ)*(H.block j).card) := by ring
      _ ≤ (K:ℝ)*(B*Real.logb 2 n) :=
        mul_le_mul_of_nonneg_left (hb.size j hj) (by positivity)
      _ = (K:ℝ)*B*Real.logb 2 n := by ring
      _ ≤ ell*(d:ℝ)*Real.logb 2 n := mul_le_mul_of_nonneg_right hKB hlog
      _ = _ := by ring
  exact ⟨fun j hj => powerset_price _ hn (ht j hj),
    fun j hj => hc _ hn _ (ht j hj) _ hb.short⟩

theorem native_cheap_scales (K : ℕ) {B ell : ℝ} (hB : 0 < B) (hell : 0 < ell) :
    ∃ d : ℕ, 1 ≤ d ∧ ∀ ν : ℝ, 0 < ν →
      ∃ β : ℝ, 0 < β ∧
        ∀ (n : ℕ), 1 < (n:ℝ) →
          ∀ (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (a : ℝ),
            H.Budget d n B a β → H.Limited Δ F d K →
            H.Cheap Δ F d ((n:ℝ)^ell) ((n:ℝ)^ν) := by
  obtain ⟨d,hd,_,h⟩ := native_cheap_scales_with_cost K hB hell
  exact ⟨d,hd,h⟩

theorem need_le (B C D : ℕ) :
    SlopesRecordSelection.need B C D ≤ B*(2*C+1)^D := by
  induction D with
  | zero => simp [SlopesRecordSelection.need]
  | succ D ih =>
    rw [SlopesRecordSelection.need]
    apply (Nat.add_le_add_left (Nat.mul_le_mul_left (2*C) ih) B).trans
    have hpow : 1 ≤ (2*C+1)^D := one_le_pow₀ (by omega)
    rw [pow_succ]
    calc
      _ ≤ B*(2*C+1)^D + 2*C*(B*(2*C+1)^D) :=
        Nat.add_le_add_right (by simpa using Nat.mul_le_mul_left B hpow) _
      _ = _ := by ring

/-- Enough spectral representatives once the independently fixed
small-code exponent is paid at every selection stage. -/
theorem native_need_lt {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {d j D : ℕ} {n Q ν γ : ℝ} (hn : 1 < n) (hν : 0 ≤ ν)
    (hγ : ν*(2*(D:ℝ)+1) ≤ γ/2)
    (hc : H.Cheap Δ F d Q (n^ν)) (hj : j < d)
    (hconst : 5 ≤ n^ν) (hlarge : 2 < n^(γ/2))
    (hA : n^γ/2 ≤ (A.card:ℝ)) :
    SlopesRecordSelection.need (codeCount H Δ F j)
      (nativeCatalogue H Δ F j).card D < A.card := by
  let B := codeCount H Δ F j
  let C := (nativeCatalogue H Δ F j).card
  have hn0 := zero_lt_one.trans hn
  have hB : (B:ℝ) ≤ n^ν := code_count_cheap hc hj
  have hC : (C:ℝ) ≤ 2*(B:ℝ) := by exact_mod_cast catalogue_card_le H Δ F j
  have h1 : 1 ≤ n^ν := Real.one_le_rpow hn.le hν
  have h2 : (2*(C:ℝ)+1) ≤ n^(2*ν) := by
    calc
      _ ≤ 5*n^ν := by linarith
      _ ≤ (n^ν)*(n^ν) := mul_le_mul_of_nonneg_right hconst (by positivity)
      _ = _ := by rw [← Real.rpow_add hn0]; congr 1; ring
  have hp : (B:ℝ)*(2*(C:ℝ)+1)^D ≤ n^(γ/2) := by
    calc
      _ ≤ n^ν*(n^(2*ν))^D :=
        mul_le_mul hB (pow_le_pow_left₀ (by positivity) h2 _) (by positivity) (by positivity)
      _ = n^(ν*(2*(D:ℝ)+1)) := by
        rw [← Real.rpow_mul_natCast hn0.le, ← Real.rpow_add hn0]
        congr 1
        ring
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hn.le hγ
  have hstrict : n^(γ/2) < n^γ/2 := by
    apply (lt_div_iff₀ (by norm_num : (0:ℝ) < 2)).mpr
    calc
      _ < n^(γ/2)*n^(γ/2) := mul_lt_mul_of_pos_left hlarge (by positivity)
      _ = n^γ := by rw [← Real.rpow_add hn0]; congr 1; ring
  have hN : ((SlopesRecordSelection.need B C D:ℕ):ℝ) ≤ (B:ℝ)*(2*(C:ℝ)+1)^D := by
    exact_mod_cast need_le B C D
  exact_mod_cast (hN.trans hp).trans_lt (hstrict.trans_le hA)

theorem select_native_representatives {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {d t j D : ℕ} {C c : ℝ}
    (hv : H.Valid Δ F d t C c) (hj : j < d) (hq : 0 < H.q)
    (hp : Positive F) (hfit : ∀ i ∈ F, Fit Δ i)
    (hAF : A ⊆ F) (hkey : H.Fixed A j)
    (hinj : Set.InjOn (H.key (j+1)) (A : Set ℚ))
    (hbig : SlopesRecordSelection.need (codeCount H Δ F j)
      (nativeCatalogue H Δ F j).card D < A.card) :
    ∃ rs : List (ℚ × NativeCode), rs.length = D ∧
      SlopesRecordSelection.Tri (nativeLow H Δ A) (nativeHigh H Δ A) rs ∧
      (∀ er ∈ rs, er.1 ∈ A ∧ er.2 ∈ nativeCatalogue H Δ F j) ∧
      (rs.map Prod.fst).Nodup := by
  exact SlopesRecordSelection.select A (nativeCatalogue H Δ F j)
    (nativeLow H Δ A) (nativeHigh H Δ A) (nativeNear H Δ A j) (codeCount H Δ F j)
    (fun b hb => nativeNear_card hv hj hp hfit hAF hkey hinj hb)
    (fun b hb i hi h => not_near_native_split hAF hi hb h)
    (fun _ hr => native_low_high_disjoint hq hr) A Subset.rfl D hbig

/-- All addresses of a later exact cell vanish under the selected lower
representative's genuine p-adic quotient, not just the witnesses. -/
theorem native_select_kills_cell {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ}
    {j : ℕ} {e b : ℚ} {V : Finset ℚ} {r : NativeCode}
    (hr : r ∈ nativeCatalogue H Δ F j)
    (hlo : e ∈ nativeLow H Δ A r) (hhi : b ∈ nativeHigh H Δ A r)
    (hV : ∀ i ∈ V, H.serial Δ j i = H.serial Δ j b) :
    ∀ i ∈ V, nativeRead H Δ e (domain r.1) r.2 (Δ i) = 0 := by
  apply nativeRead_kills_cell (nativeCatalogue_spec hr).1 _ hV
  intro l hl
  exact ((mem_filter.mp hlo).2 l hl).trans ((mem_filter.mp hhi).2 l hl)

end

#print axioms native_cheap_scales
#print axioms native_need_lt
#print axioms select_native_representatives
#print axioms native_select_kills_cell
end AffineCollision.NativeSlopes

