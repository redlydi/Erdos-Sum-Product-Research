import SumProduct.Arithmetic.FixedDifference
import V9

/-! A physical common-gauge walk for one genuine Shifts row, using
QiuFixedDifference's generic finite branching lemmas, but not its Estimate II. -/
namespace AffineCollision.PhysicalShifts
open Qiu.FixedDifference

variable {α β : Type}

theorem ratRules : AddRules ℚ where
  assoc := add_assoc
  comm := add_comm
  zero_add := zero_add
  cancel_right := fun _ _ _ => add_right_cancel
  eq_neg := fun _ _ => add_eq_zero_iff_eq_neg

structure Row (α β : Type) where
  x : α → ℚ
  y : α → ℚ
  left : α → β
  right : α → β
  gauge : β → ℚ
  h : ℚ
  h_ne : h ≠ 0
  hx : ∀ a, 0 < x a
  hy : ∀ a, 0 < y a
  hg : ∀ b, 0 < gauge b
  xInj : Function.Injective x
  yInj : Function.Injective y
  diff : ∀ a, y a = x a + h

namespace Row

variable (R : Row α β)

def dep (a : α) (sw : Bool) : ℚ := if sw then R.y a else R.x a
def key (a : α) (sw : Bool) : β := if sw then R.right a else R.left a
def sign (sw : Bool) : ℚ := if sw then -R.h else R.h
def u (a : α) (sw : Bool) : ℚ := R.dep a sw / R.gauge (R.key a sw)
def v (a : α) (sw : Bool) : ℚ := R.u a (!sw)

lemma dep_pos (a : α) (sw : Bool) : 0 < R.dep a sw := by
  cases sw <;> simp [dep, R.hx, R.hy]
lemma dep_inj (sw : Bool) : Function.Injective (fun a => R.dep a sw) := by
  cases sw
  · simpa [dep] using R.xInj
  · simpa [dep] using R.yInj
lemma sign_ne (sw : Bool) : R.sign sw ≠ 0 := by
  cases sw <;> simp [sign, R.h_ne]
lemma dep_diff (a : α) (sw : Bool) :
    R.dep a (!sw) = R.dep a sw + R.sign sw := by
  cases sw <;> simp [dep, sign, R.diff]

def turn (s : Frame α ℚ) : Bool := decide (s.terms.length % 2 = 0)
lemma turn_next (s : Frame α ℚ) (a : α) (b : ℚ) :
    turn (successor s a b) = !(turn s) := by
  simp only [turn, successor, List.length_cons]
  have hflip : (s.terms.length+1)%2=0 ↔ ¬ s.terms.length % 2 = 0 := by omega
  change decide ((s.terms.length+1)%2=0) = !decide (s.terms.length%2=0)
  simp only [hflip, decide_not]

def color (s : Frame α ℚ) : Bool × β := (turn s, R.key s.vertex (turn s))
def hit [DecidableEq β] (b : Bool × β) (a : α) : Bool := decide (R.key a b.1 = b.2)

lemma hit_self [DecidableEq β] (s : Frame α ℚ) : R.hit (R.color s) s.vertex = true := by
  simp [hit, color]

/-- Divide the usual expanding walk equation by its accumulated gain.
Old terms then stay unchanged, permitting the standard zero-free branching lemma. -/
def stretch (s : Frame α ℚ) : ℚ :=
  (if total s.terms = 0 then 1 else total s.terms) / R.gauge (R.key s.vertex (turn s))
def term (s : Frame α ℚ) (a : α) : ℚ :=
  R.sign (turn s) * (if total s.terms = 0 then 1 else total s.terms) / R.dep a (turn s)
def initial (a : α) : Frame α ℚ := ⟨a, [R.gauge (R.left a)]⟩

lemma initial_zeroFree (a : α) : ZeroFree (R.initial a).terms := by
  apply extend_zeroFree ratRules (xs := [])
  · intro l r sp _
    cases sp
    rfl
  · simpa [subsetSums] using (R.hg (R.left a)).ne'

lemma initial_scale (a : α) : R.stretch (R.initial a) = 1 := by
  simp [stretch, initial, turn, key, total, (R.hg (R.left a)).ne']

lemma term_inj (s : Frame α ℚ) : Function.Injective (R.term s) := by
  intro a b hab
  apply R.dep_inj (turn s)
  let t : ℚ := if total s.terms = 0 then 1 else total s.terms
  have ht : t ≠ 0 := by
    by_cases hz : total s.terms = 0 <;> simp [t, hz]
  have hnum := mul_ne_zero (R.sign_ne (turn s)) ht
  change R.sign (turn s) * t / R.dep a (turn s) =
      R.sign (turn s) * t / R.dep b (turn s) at hab
  exact (mul_left_cancel₀ hnum
    ((div_eq_div_iff (R.dep_pos a _).ne' (R.dep_pos b _).ne').mp hab)).symm

lemma takeAll (xs : List ℚ) : Split xs xs [] := by
  induction xs with
  | nil => exact Split.nil
  | cons a xs ih => exact Split.left ih

lemma total_nz {xs : List ℚ} (hz : ZeroFree xs) (hne : xs ≠ []) : total xs ≠ 0 :=
  fun hat => hne (hz _ _ (takeAll _) hat)

lemma tell_term [DecidableEq β] (s : Frame α ℚ) (a : α)
    (ht : R.hit (R.color s) a = true) :
    R.term s a = R.sign (turn s) * R.stretch s / R.u a (turn s) := by
  have hkey : R.key a (turn s) = R.key s.vertex (turn s) := of_decide_eq_true ht
  unfold term stretch u
  rw [hkey]
  split <;> field_simp [(R.hg _).ne', (R.dep_pos _ _).ne']

lemma tell_scale [DecidableEq β] (s : Frame α ℚ) (a : α)
    (ht : R.hit (R.color s) a = true)
    (ho : total s.terms ≠ 0)
    (hn : total (successor s a (R.term s a)).terms ≠ 0) :
    R.stretch (successor s a (R.term s a)) =
      R.stretch s * R.v a (turn s) / R.u a (turn s) := by
  have hkey : R.key a (turn s) = R.key s.vertex (turn s) := of_decide_eq_true ht
  have hsnew : R.stretch (successor s a (R.term s a)) =
      (R.term s a + total s.terms) / R.gauge (R.key a (!turn s)) := by
    rw [stretch, ite_eq_right hn, turn_next]
    rfl
  rw [hsnew, stretch, ite_eq_right ho, term, ite_eq_right ho, v, u, u, hkey, R.dep_diff]
  field_simp [(R.hg _).ne', (R.dep_pos _ _).ne']
  ring

def physical (a : α) (sw : Bool) : ℚ × ℚ := (R.u a sw, R.v a sw)

/-- The positive monomials in the normalized departing/arriving values. -/
def monTerms (t : ℚ) : List (ℚ × ℚ) → List ℚ
  | [] => []
  | (u,v) :: xs => (t / u) :: monTerms (t*v/u) xs

def endScale (t : ℚ) : List (ℚ × ℚ) → ℚ
  | [] => t
  | (u,v) :: xs => endScale (t*v/u) xs

def signed (sw : Bool) : List ℚ → List ℚ
  | [] => []
  | a :: xs => (R.sign sw * a) :: signed (!sw) xs

def allLabels (core : List α) : List (ℚ × ℚ) :=
  core.flatMap (fun a => [R.physical a false, R.physical a true])

lemma physical_mem {core : List α} {a : α} (ha : a ∈ core) (sw : Bool) :
    R.physical a sw ∈ R.allLabels core := by
  apply List.mem_flatMap.mpr
  refine ⟨_, ha, ?_⟩
  cases sw <;> simp

lemma appendTotal (a b : List ℚ) : total (a ++ b) = total a + total b := by
  induction a with
  | nil => simp [total]
  | cons h t ih => simp [total, ih, add_assoc]

/-- Read selected physical labels from any true branch and prove its telescoping
relation and positional nonvanishing. Arbitrary numerical repetitions in the
ungrouped row are not mistaken for distinct addresses. -/
theorem records_sound [DecidableEq β] (core : List α) (k : ℕ) (s : Frame α ℚ)
    (hf : ZeroFree s.terms) (hne : s.terms ≠ [])
    {out : α × List ℚ}
    (ho : out ∈ records R.hit R.color R.term core k s) :
    ∃ qs : List (ℚ × ℚ),
      qs.length = k ∧
      (∀ p ∈ qs, p ∈ R.allLabels core) ∧
      out.2 = R.signed (turn s) (monTerms (R.stretch s) qs) ∧
      ZeroFree (out.2.reverse ++ s.terms) ∧
      total (out.2.reverse ++ s.terms) =
        R.gauge (R.key out.1 (turn ⟨out.1, out.2.reverse ++ s.terms⟩)) *
          endScale (R.stretch s) qs := by
  induction k generalizing s out with
  | zero =>
    simp only [records, List.mem_singleton] at ho
    subst out
    refine ⟨[], rfl, by simp, rfl, hf, ?_⟩
    simp only [List.reverse_nil, List.nil_append, stretch, endScale, ite_eq_right (total_nz hf hne)]
    field_simp [(R.hg _).ne']
  | succ k ih =>
    obtain ⟨a, ha, hp⟩ := List.mem_flatMap.mp ho
    obtain ⟨p, hpin, rfl⟩ := List.mem_map.mp hp
    have hah := mem_avoid.mp ha
    obtain ⟨hac, hat⟩ := List.mem_filter.mp hah.1
    let ns := successor s a (R.term s a)
    have hnf : ZeroFree ns.terms := extend_zeroFree ratRules hf hah.2
    have hnn : ns.terms ≠ [] := by simp [ns, successor]
    obtain ⟨qs, hlen, hon, hr, hpf, hfinal⟩ := ih ns hnf hnn (out := p) hpin
    have hsc := R.tell_scale s a hat (total_nz hf hne) (total_nz hnf hnn)
    have htr := turn_next s a (R.term s a)
    refine ⟨R.physical a (turn s) :: qs, by simp [hlen], ?_, ?_, ?_, ?_⟩
    · intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact R.physical_mem hac _
      · exact hon _ hp
    · change R.term s a :: p.2 = _
      rw [R.tell_term s a hat, hr]
      simp only [physical, monTerms, signed, ns, htr, hsc, mul_div_assoc]
    · simpa [List.reverse_cons, List.append_assoc, ns, successor] using hpf
    · simp only [physical, endScale]
      rw [← hsc]
      simpa [List.reverse_cons, List.append_assoc, ns, successor] using hfinal

#print axioms term_inj
#print axioms tell_scale
#print axioms records_sound

/-- Inline rendering of the sign list used by an atlas. -/
def stamp (δ : Bool → ℚ) (b : Bool) : List ℚ → List ℚ
  | [] => []
  | x :: xs => (δ b * x) :: stamp δ (!b) xs

lemma stamp_eq (b : Bool) (xs : List ℚ) : R.signed b xs = stamp R.sign b xs := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih => simp [signed, stamp, ih]

/-- An arithmetic one-block atlas depends only on signed monomials and a
fixed right-hand side. It says nothing about a named gauge graph. -/
def AllowedAtlas (lab : List (ℚ × ℚ)) (k : ℕ)
    (C D : ℚ) (δ : Bool → ℚ) (sw : Bool)
    (catalog : List (List ℚ)) : Prop :=
  ∀ qs : List (ℚ × ℚ), qs.length = k → (∀ p ∈ qs, p ∈ lab) →
    let rs := stamp δ sw (monTerms 1 qs)
    ZeroFree (rs.reverse ++ [C]) →
    total (rs.reverse ++ [C]) = D * endScale 1 qs → rs ∈ catalog

/-- The extra nondegeneracy needed upon normalizing the closing equation follows
from the actual positional zero-free property; not a distinctness assumption. -/
theorem closing_has_no_proper_zero {C D : ℚ} {rs l r : List ℚ}
    (hfree : ZeroFree (rs.reverse ++ [C]))
    (hclose : total (rs.reverse ++ [C]) = D)
    (hsp : Split ((-D) :: (rs.reverse ++ [C])) l r)
    (hvan : total l = 0) : l = [] ∨ r = [] := by
  apply close_nondegenerate ratRules hfree _ hsp hvan
  simp [total, hclose]

/-- Use a numeric atlas at each pair of endpoint gauges. This directly discharges
the single-row physical gauge walk; no fixed-difference estimate is invoked. -/
theorem physical_walk_of_one_block_atlases [DecidableEq α] [DecidableEq β]
    (good : List α) (hGood : good.Nodup)
    (palette : List (Bool × β)) (hpalette : ∀ s : Frame α ℚ, R.color s ∈ palette)
    (d k cap : ℕ) (large : d * palette.length < good.length)
    (hAtlas : ∀ C D : ℚ, 0 < C → 0 < D →
      ∃ cat : List (List ℚ), cat.length ≤ cap ∧
        AllowedAtlas (R.allLabels good) k C D R.sign false cat) :
    (d - 2^(1+k))^k ≤ cap * palette.length := by
  obtain ⟨atlas, hc, hgood⟩ :
      ∃ atlas : β → (Bool × β) → List (List ℚ),
        (∀ l b, (atlas l b).length ≤ cap) ∧
        (∀ l b, AllowedAtlas (R.allLabels good) k (R.gauge l) (R.gauge b.2)
          R.sign false (atlas l b)) := by
    choose u hu using (fun (l : β) (b : Bool × β) =>
      hAtlas (R.gauge l) (R.gauge b.2) (R.hg _) (R.hg _))
    exact ⟨u, fun l b => (hu l b).1, fun l b => (hu l b).2⟩
  classical
  -- Pick the actual starting gauge before any path, via the same degree prune.
  obtain ⟨core, hsub, hbal, hlen⟩ := prune R.hit palette good d
  have hpos : 0 < core.length := by omega
  obtain ⟨a, ha⟩ := List.length_pos_iff_exists_mem.mp hpos
  have hnd := hGood.sublist hsub
  have hd : ∀ s : Frame α ℚ, s.vertex ∈ core → ZeroFree s.terms →
      d ≤ core.countP (R.hit (R.color s)) := by
    intro s hs _
    rcases hbal _ (hpalette s) with hzero | hgt
    · have hp := List.countP_pos_iff.mpr ⟨_, hs, R.hit_self s⟩
      omega
    · omega
  have hu : ∀ s t, core.countP (fun a => decide (R.term s a = t)) ≤ 1 := by
    intro s t
    have hh := List.nodup_iff_count_le_one.mp (hnd.map (R.term_inj s)) t
    have hb (a : α) : (R.term s a == t) = decide (R.term s a = t) := by
      by_cases h : R.term s a = t <;> simp [h]
    simpa [List.count, Function.comp_def,hb] using hh
  let ps := records R.hit R.color R.term core k (R.initial a)
  let tag (p : α × List ℚ) := R.color ⟨p.1, p.2.reverse ++ (R.initial a).terms⟩
  have hn := records_lower ratRules R.hit R.color R.term core (1+k) d hd hu
    k (R.initial a) ha (R.initial_zeroFree a) (by simp [initial])
  have hs := records_unique R.hit R.color R.term core hu k (R.initial a)
  apply Nat.le_trans hn
  apply cover_bound tag palette ps cap
  · intro b
    by_cases hmem : b ∈ palette
    · let fs := ps.filter (fun p => decide (tag p = b))
      have hf : fs.Sublist ps := List.filter_sublist
      have hh := cover_bound (fun p : α × List ℚ => p.2) (atlas (R.left a) b) fs 1
        (fun r => Nat.le_trans hf.countP_le (hs r)) (by
          intro p hp
          obtain ⟨hm,hk⟩ := List.mem_filter.mp hp
          have hk' : tag p = b := of_decide_eq_true hk
          obtain ⟨qs, hlen', hlabels, hp', hfr, hcalc⟩ :=
            R.records_sound core k (R.initial a) (R.initial_zeroFree a) (by simp [initial]) hm
          have hz : turn (R.initial a) = false := rfl
          rw [hz, R.initial_scale, R.stamp_eq] at hp'
          rw [R.initial_scale] at hcalc
          have hev : R.gauge (R.key p.1 (turn ⟨p.1, p.2.reverse ++ (R.initial a).terms⟩)) =
              R.gauge b.2 := congrArg (fun z : Bool × β => R.gauge z.2) hk'
          rw [hev] at hcalc
          have hl : ∀ z ∈ qs, z ∈ R.allLabels good := by
            intro z hz
            obtain ⟨e, he, hm⟩ := List.mem_flatMap.mp (hlabels z hz)
            exact List.mem_flatMap.mpr ⟨e, hsub.subset he, hm⟩
          change p.2 ∈ atlas (R.left a) b
          rw [hp'] at hfr hcalc ⊢
          exact (hgood (R.left a) b) qs hlen' hl hfr hcalc)
      rw [List.countP_eq_length_filter]
      exact Nat.le_trans (by simpa [fs] using hh) (hc (R.left a) b)
    · have hzero : ps.countP (fun p => decide (tag p = b)) ≤ 0 := by
        apply Nat.le_of_eq
        apply List.countP_eq_zero.mpr
        intro p _ hp
        exact hmem ((of_decide_eq_true hp : tag p = b) ▸ hpalette _)
      omega
  · intro p _
    apply hpalette

#print axioms closing_has_no_proper_zero
#print axioms physical_walk_of_one_block_atlases


/-- Positive monomials read from a list of input pairs. These identities
are the promised bounded-format integer-exponent formulas. -/
lemma endScale_prod (t : ℚ) (xs : List (ℚ × ℚ)) :
    endScale t xs = t * (xs.map (fun p => p.2 / p.1)).prod := by
  induction xs generalizing t with
  | nil => simp [endScale]
  | cons p xs ih =>
    cases p with
    | mk x y =>
        simp only [endScale, ih, List.map_cons, List.prod_cons]
        rw [mul_div_assoc, mul_assoc]

lemma monTerms_snoc (t : ℚ) (xs : List (ℚ × ℚ)) (p : ℚ × ℚ) :
    monTerms t (xs ++ [p]) = monTerms t xs ++ [endScale t xs / p.1] := by
  induction xs generalizing t with
  | nil => cases p; simp [monTerms, endScale]
  | cons q qs ih =>
    cases q
    simp [monTerms, endScale, ih]

/-- Finite set of ordered length-k words, with repeated letters permitted. -/
def wordSet {X : Type} [DecidableEq X] (S : Finset X) : ℕ → Finset (List X)
  | 0 => {[]}
  | k+1 => ((S.product (wordSet S k)).image (fun p => p.1 :: p.2))

lemma mem_wordSet {X : Type} [DecidableEq X] {S : Finset X} {k : ℕ} {xs : List X} :
    xs ∈ wordSet S k ↔ xs.length = k ∧ ∀ a ∈ xs, a ∈ S := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [wordSet]
  | succ k ih =>
    cases xs with
    | nil => simp [wordSet]
    | cons a xs =>
      change _ ∈ ((S ×ˢ wordSet S k).image (fun p => p.1 :: p.2)) ↔ _
      simp only [Finset.mem_image, Finset.mem_product, List.cons.injEq, Prod.exists,
        List.length_cons, Nat.succ.injEq, List.mem_cons]
      constructor
      · rintro ⟨b, ys, ⟨hb, hy⟩, rfl, rfl⟩
        obtain ⟨h, hx⟩ := ih.mp hy
        exact ⟨h, fun q hq => hq.elim (fun h => h ▸ hb) (hx q)⟩
      · rintro ⟨hl, hh⟩
        exact ⟨a, xs, ⟨hh a (Or.inl rfl), ih.mpr ⟨hl, fun q hq => hh q (Or.inr hq)⟩⟩, rfl, rfl⟩

lemma card_wordSet {X : Type} [DecidableEq X] (S : Finset X) (k : ℕ) :
    (wordSet S k).card ≤ S.card ^ k := by
  induction k with
  | zero => simp [wordSet]
  | succ k ih =>
    unfold wordSet
    apply Finset.card_image_le.trans
    change (S ×ˢ wordSet S k).card ≤ _
    rw [Finset.card_product, pow_succ, Nat.mul_comm]
    exact Nat.mul_le_mul_right _ ih

/-- Only the specialized one-block cardinality form of Qiu Proposition 7.1
is an external input. The definition concerns numeric rational tuples and
does not mention walks, gauges, physical rows, collisions or energies.

In an application Θ is the popular-multiplier predicate on one common
noise set. The integer L bounds the support of the input tuple, cap the
cardinality of its monomial image; use the uniform distribution on one
representative of each image element in the entropy statement. -/
def OneBlockMonomialCap (k L cap : ℕ) (Θ : ℚ → Prop) : Prop :=
  ∀ (T : Finset (List (ℚ × ℚ))) (_hsize : T.card ≤ L),
    (∀ qs ∈ T, qs.length = k ∧
      ∀ p ∈ qs, 0 < p.1 ∧ 0 < p.2 ∧ Θ p.1 ∧ Θ p.2) →
    ∀ C D : ℚ, 0 < C → 0 < D →
    ∀ δ : Bool → ℚ, (∀ b, δ b ≠ 0) →
    (∀ qs ∈ T, let rs := stamp δ false (monTerms 1 qs)
      total (rs.reverse ++ [C]) = D * endScale 1 qs ∧
      ∀ a b, Split ((-(D * endScale 1 qs)) :: (rs.reverse ++ [C])) a b →
        total a = 0 → a = [] ∨ b = []) →
    (T.image (fun qs => (monTerms 1 qs, endScale 1 qs))).card ≤ cap

/-- Obtain the arithmetic atlas for each endpoint from the numeric
Proposition 7.1 interface. The full input-support size is charged. -/
theorem atlas_of_one_block (lab : List (ℚ × ℚ)) (k L cap : ℕ)
    (Θ : ℚ → Prop)
    (hs : lab.length ^ k ≤ L)
    (hprop : ∀ p ∈ lab, 0 < p.1 ∧ 0 < p.2 ∧ Θ p.1 ∧ Θ p.2)
    (mono : OneBlockMonomialCap k L cap Θ)
    (C D : ℚ) (hC : 0 < C) (hD : 0 < D)
    (δ : Bool → ℚ) (hδ : ∀ b, δ b ≠ 0) :
    ∃ cat : List (List ℚ), cat.length ≤ cap ∧ AllowedAtlas lab k C D δ false cat := by
  classical
  let T := (wordSet lab.toFinset k).filter (fun qs =>
    let rs := stamp δ false (monTerms 1 qs)
    ZeroFree (rs.reverse ++ [C]) ∧ total (rs.reverse ++ [C]) = D * endScale 1 qs)
  have hc : T.card ≤ L := by
    apply (Finset.card_filter_le _ _).trans
    apply (card_wordSet _ _).trans
    exact (Nat.pow_le_pow_left (List.toFinset_card_le _) _).trans hs
  have hm := mono T hc (by
    intro qs hqs
    have hh := mem_wordSet.mp (Finset.mem_filter.mp hqs).1
    exact ⟨hh.1, fun p hp => hprop _ (by simpa using hh.2 _ hp)⟩)
    C D hC hD δ hδ (by
      intro qs hqs
      obtain ⟨hf, he⟩ := (Finset.mem_filter.mp hqs).2
      exact ⟨he, fun a b ha hb => closing_has_no_proper_zero hf he ha hb⟩)
  let A := T.image (fun qs => (monTerms 1 qs, endScale 1 qs))
  let cat := (A.image (fun q => stamp δ false q.1)).toList
  have hh : cat.length ≤ cap := by
    simpa [cat] using (Finset.card_image_le.trans hm :
      (A.image (fun q => stamp δ false q.1)).card ≤ cap)
  refine ⟨cat, hh, ?_⟩
  intro qs hlen hp rs hf he
  have hqs : qs ∈ T := Finset.mem_filter.mpr
    ⟨mem_wordSet.mpr ⟨hlen, fun p h => by simpa using hp p h⟩, hf, he⟩
  apply Finset.mem_toList.mpr
  exact Finset.mem_image.mpr ⟨(monTerms 1 qs, endScale 1 qs), Finset.mem_image_of_mem _ hqs, rfl⟩

#print axioms endScale_prod
#print axioms monTerms_snoc
#print axioms atlas_of_one_block


lemma allLabels_length (good : List α) : (R.allLabels good).length = 2 * good.length := by
  induction good with
  | nil => simp [allLabels]
  | cons a xs ih =>
    simp only [allLabels, List.flatMap_cons, List.length_append, List.length_cons,
      List.length_nil] at ih ⊢
    omega

/-- Finite physical Shifts contradiction from a one-block monomial cap and bona fide
popular endpoint moves. Here the good list is still a list of original addresses. -/
theorem physical_walk_of_one_block [DecidableEq α] [DecidableEq β]
    (good : List α) (hGood : good.Nodup)
    (palette : List (Bool × β)) (hpalette : ∀ s : Frame α ℚ, R.color s ∈ palette)
    (d k L cap : ℕ) (large : d * palette.length < good.length)
    (Θ : ℚ → Prop)
    (hPopular : ∀ a ∈ good, ∀ b : Bool, Θ (R.u a b))
    (hL : (2 * good.length) ^ k ≤ L)
    (mono : OneBlockMonomialCap k L cap Θ)
    (gap : cap * palette.length < (d - 2^(1+k))^k) : False := by
  apply (not_lt_of_ge (R.physical_walk_of_one_block_atlases good hGood palette hpalette d k cap large ?_)) gap
  intro C D hC hD
  apply atlas_of_one_block (R.allLabels good) k L cap Θ _ _ mono C D hC hD R.sign R.sign_ne
  · rw [R.allLabels_length]
    exact hL
  · intro p hp
    obtain ⟨a, ha, hp⟩ := List.mem_flatMap.mp hp
    simp at hp
    have how : ∀ b : Bool, 0 < R.u a b :=
      fun b => div_pos (R.dep_pos a b) (R.hg (R.key a b))
    rcases hp with rfl | rfl
    · exact ⟨how _, how _, hPopular _ ha _, hPopular _ ha _⟩
    · exact ⟨how _, how _, hPopular _ ha _, hPopular _ ha _⟩

#print axioms physical_walk_of_one_block

end Row
end AffineCollision.PhysicalShifts

