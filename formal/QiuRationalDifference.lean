import QiuFixedDifference
import Mathlib.Tactic

/-! Actual two-colour positive rational fixed-difference representations and path scalars.
See QiuFixedDifference.lean (Std) for proofs of all finite counting and path lemmas. -/
namespace Qiu.FixedDifference.RationalCase
open Qiu.FixedDifference

def ratRules : AddRules ℚ where
  assoc := add_assoc
  comm := add_comm
  zero_add := zero_add
  cancel_right := fun _ _ _ => add_right_cancel
  eq_neg := fun _ _ => add_eq_zero_iff_eq_neg

/-- A vertex encodes (x,x-a) with both coordinates strictly positive. -/
def Rep (a : ℚ) := {x : ℚ // 0 < x ∧ 0 < x - a}
instance (a : ℚ) : DecidableEq (Rep a) := inferInstanceAs (DecidableEq (Subtype _))

def first {a : ℚ} (v : Rep a) (sw : Bool) : ℚ := if sw then v.val-a else v.val
def second {a : ℚ} (v : Rep a) (sw : Bool) : ℚ := first v (!sw)
def diff (a : ℚ) (sw : Bool) : ℚ := if sw then -a else a

lemma first_pos {a : ℚ} (v : Rep a) (sw : Bool) : 0 < first v sw := by
  cases sw <;> simp only [first, Bool.false_eq_true, if_false, if_true]
  · exact v.property.1
  · exact v.property.2

lemma diff_eq {a : ℚ} (sw : Bool) (v : Rep a) : first v sw = diff a sw + second v sw := by
  cases sw <;> simp [first, second, diff]
  ring

lemma first_injective {a : ℚ} (sw : Bool) : Function.Injective (fun v : Rep a => first v sw) := by
  intro u v h
  apply Subtype.ext
  cases sw <;> simpa [first] using h

/-- Vertex 1 is unswapped; each accepted step toggles the orientation. -/
def orient {a : ℚ} (s : Frame (Rep a) ℚ) : Bool := decide (s.terms.length % 2 = 0)
lemma orient_successor {a : ℚ} (s : Frame (Rep a) ℚ) (v : Rep a) (r : ℚ) :
    orient (successor s v r) = !(orient s) := by
  simp only [orient, successor, List.length_cons]
  by_cases h : s.terms.length % 2 = 0 <;> simp [h] <;> omega

/-- At each step source.second and destination.first use the same coordinate
of their unflipped representations. The color key is (coordinate, input class). -/
def hit {a : ℚ} {β : Type} [DecidableEq β] (classOf : ℚ → β) (c : Bool × β) (v : Rep a) : Bool :=
  decide (classOf (first v c.1) = c.2)
def color {a : ℚ} {β : Type} (classOf : ℚ → β) (s : Frame (Rep a) ℚ) : Bool × β :=
  (!(orient s), classOf (second s.vertex (orient s)))

lemma hit_self {a : ℚ} {β : Type} [DecidableEq β] (c : ℚ → β) (s : Frame (Rep a) ℚ) :
    hit c (color c s) s.vertex = true := by simp [hit, color, second]

def qstep {a : ℚ} (s : Frame (Rep a) ℚ) (v : Rep a) : ℚ :=
  second s.vertex (orient s) / first v (!(orient s))

theorem popular_step {a : ℚ} {β : Type} [DecidableEq β] (c : ℚ → β)
    (Γ : ℚ → Prop) (s : Frame (Rep a) ℚ) (v : Rep a)
    (hclass : ∀ i j : ℚ, c i = c j → Γ (i/j))
    (h : hit c (color c s) v = true) : Γ (qstep s v) := by
  apply hclass
  exact (of_decide_eq_true h).symm

/-- Residual equals t_i*y_i on reachable frames. The fallback is immaterial there,
and makes the candidate-code injective for every frame including artificial ones. -/
def residual {a : ℚ} (s : Frame (Rep a) ℚ) : ℚ := - total s.terms
def safeResidual {a : ℚ} (s : Frame (Rep a) ℚ) : ℚ :=
  if residual s = 0 then 1 else residual s
def scale {a : ℚ} (s : Frame (Rep a) ℚ) : ℚ := residual s / second s.vertex (orient s)
def term {a : ℚ} (s : Frame (Rep a) ℚ) (v : Rep a) : ℚ :=
  diff a (!(orient s)) * safeResidual s / first v (!(orient s))
def initial {a : ℚ} (v : Rep a) : Frame (Rep a) ℚ := ⟨v, [-second v false]⟩

lemma initial_properties {a : ℚ} (v : Rep a) :
    orient (initial v) = false ∧ 0 < residual (initial v) ∧ scale (initial v) = 1 ∧
    ZeroFree (initial v).terms := by
  have hp := first_pos v true
  have hp' : 0 < second v false := hp
  have hs : residual (initial v) = second v false := by simp [residual, initial, total]
  have ho : orient (initial v) = false := rfl
  refine ⟨ho, hs ▸ hp', ?_, ?_⟩
  · simp only [scale, hs, ho]; exact div_self hp'.ne'
  · apply extend_zeroFree ratRules (xs := [])
    · intro u w hw hz
      cases hw
      rfl
    · simpa [subsetSums] using hp'.ne'

lemma positive_step {a : ℚ} (s : Frame (Rep a) ℚ) (v : Rep a) (hs : 0 < residual s) :
    0 < residual (successor s v (term s v)) ∧
    scale (successor s v (term s v)) = scale s * qstep s v ∧
    term s v = diff a (!(orient s)) * (scale s * qstep s v) := by
  let sw := !(orient s)
  have hx := first_pos v sw
  have hy : 0 < second v sw := first_pos v (!sw)
  have hy0 : 0 < second s.vertex (orient s) := first_pos _ _
  have hh := diff_eq sw v
  have he : residual (successor s v (term s v)) = residual s / first v sw * second v sw := by
    change -(term s v + total s.terms) = _
    have ht : total s.terms = -residual s := by simp [residual]
    rw [ht]
    simp only [term, safeResidual, if_neg hs.ne']
    change -(diff a sw * residual s / first v sw + -residual s) = _
    field_simp [hx.ne']
    linear_combination residual s * hh
  have he' : scale s * qstep s v = residual s / first v sw := by
    simp only [scale, qstep, sw]
    field_simp [hy0.ne', (first_pos v (!(orient s))).ne']
  refine ⟨by rw [he]; positivity, ?_, ?_⟩
  · rw [he', scale, he, orient_successor]
    change _ / second v sw = _
    field_simp [hy.ne', hx.ne']
    ring
  · rw [he']
    simp [term, safeResidual, hs.ne', sw, mul_div_assoc]

lemma term_injective {a : ℚ} (ha : a ≠ 0) (s : Frame (Rep a) ℚ) :
    Function.Injective (term s) := by
  have hs : safeResidual s ≠ 0 := by by_cases h : residual s = 0 <;> simp [safeResidual, h]
  have hd : diff a (!(orient s)) ≠ 0 := by unfold diff; split <;> simp_all
  intro u v h
  apply first_injective (!(orient s))
  unfold term at h
  have hh := (div_eq_div_iff (first_pos u _).ne' (first_pos v _).ne').mp h
  exact (mul_left_cancel₀ (mul_ne_zero hd hs) hh).symm


/-- The raw recorded terms are fixed signed, nonzero multiples of the cumulative products. -/
def weighted (a : ℚ) (sw : Bool) (t : ℚ) : List ℚ → List ℚ
  | [] => []
  | q :: qs => (diff a (!sw) * (t*q)) :: weighted a (!sw) (t*q) qs

/-- An arithmetic predicate only on q, the endpoint, the initial scale/orientation, and
the accumulated terms. There is NO path, set of representations, or graph in this
definition. In the last step x_end replaces both the last increment and y_end, as
in (7.5); previous terms have no nonempty zero subsum, so the equation is nondegenerate. -/
def admissible (a : ℚ) (Γ : ℚ → Prop) (e : Rep a)
    (sw : Bool) (t : ℚ) (older : List ℚ) : List ℚ → Prop
  | [] => False
  | [q] => Γ q ∧ ZeroFree older ∧ total (t*q*first e (!sw) :: older) = 0
  | q :: q' :: qs => Γ q ∧ admissible a Γ e (!sw) (t*q)
      ((diff a (!sw) * (t*q)) :: older) (q' :: qs)

theorem final_equation {a : ℚ} (s : Frame (Rep a) ℚ) (v : Rep a) :
    total ((scale s * qstep s v * first v (!(orient s))) :: s.terms) = 0 := by
  simp only [scale, qstep, total, residual]
  have hc : second s.vertex (orient s) ≠ 0 := (first_pos _ _).ne'
  field_simp [hc, (first_pos v _).ne']
  ring

/-- Every surviving walk gives positive, popular multipliers producing an admissible
record; cumulative products, terminal coefficients and signs are actual rationals. -/
theorem walks_sound {a : ℚ} {β : Type} [DecidableEq β] (classOf : ℚ → β)
    (Γ : ℚ → Prop) (core : List (Rep a))
    (hedge : ∀ s v, s.vertex ∈ core → v ∈ core → hit classOf (color classOf s) v → Γ (qstep s v))
    (k : Nat) (s : Frame (Rep a) ℚ) (hs : 0 < residual s) (hv : s.vertex ∈ core)
    (hf : ZeroFree s.terms) {e : Rep a} {rs : List ℚ}
    (hm : (e, rs) ∈ records (hit classOf) (color classOf) term core (k+1) s) :
    ∃ qs, qs.length = k+1 ∧ rs = weighted a (orient s) (scale s) qs ∧
      admissible a Γ e (orient s) (scale s) s.terms qs := by
  induction k generalizing s e rs with
  | zero =>
    obtain ⟨v,hv',hm'⟩ := List.mem_flatMap.mp hm
    obtain ⟨p,hp,hpe⟩ := List.mem_map.mp hm'
    simp only [records, List.mem_singleton, successor] at hp
    subst p
    have hh := List.mem_filter.mp (mem_avoid.mp hv').1
    have hΓ := hedge s v hv hh.1 hh.2
    have ⟨he,hr⟩ := Prod.mk.inj hpe
    subst e; subst rs
    have hp := positive_step s v hs
    exact ⟨[qstep s v], rfl, by simp only [weighted, hp.2.2], hΓ, hf, final_equation _ _⟩
  | succ k ih =>
    obtain ⟨v,hv',hm'⟩ := List.mem_flatMap.mp hm
    obtain ⟨p,hp,hpe⟩ := List.mem_map.mp hm'
    have hh := List.mem_filter.mp (mem_avoid.mp hv').1
    have hΓ := hedge s v hv hh.1 hh.2
    have ht := positive_step s v hs
    have hf' := extend_zeroFree ratRules hf (mem_avoid.mp hv').2
    have ⟨he,hr⟩ := Prod.mk.inj hpe
    obtain ⟨qs,hl,hr',ha'⟩ := ih (successor s v (term s v)) ht.1 hh.1 hf' (e := p.1) (rs := p.2) hp
    cases qs with
    | nil => simp at hl
    | cons q qs =>
      refine ⟨qstep s v :: q :: qs, ?_, ?_, ?_⟩
      · simp only [List.length_cons] at hl ⊢
        omega
      · rw [← hr, hr', orient_successor, ht.2.1, ht.2.2]
        rfl
      · refine ⟨hΓ, ?_⟩
        rw [orient_successor, ht.2.1] at ha'
        simpa only [successor, ht.2.2, ← he] using ha'

/-- The only arithmetic oracle used below is a per-endpoint *monomial record*
cover. It quantifies solely over multipliers satisfying the admissible equation,
independently of paths. Proposition 7.1 would give its size bound via a uniform law. -/
def RecordCover (a : ℚ) (Γ : ℚ → Prop) (start e : Rep a)
    (steps : Nat) (atlas : List (List ℚ)) : Prop :=
  ∀ qs : List ℚ, qs.length = steps →
    admissible a Γ e false 1 [-second start false] qs →
    weighted a false 1 qs ∈ atlas


/-- Finite rational form of Estimate II. A fixed-difference class of more than
d·|palette| representations forces the reverse inequality to the power gap.
In applications |palette| ≤ 2m₀, and B comes from the one-block case of Prop. 7.1. -/
theorem finite_estimate_II {a : ℚ} (ha : a ≠ 0) {β : Type} [DecidableEq β]
    (classOf : ℚ → β) (Γ : ℚ → Prop)
    (vertices : List (Rep a)) (hn : vertices.Nodup)
    (palette : List (Bool × β))
    (hpal : ∀ s : Frame (Rep a) ℚ, s.vertex ∈ vertices → color classOf s ∈ palette)
    (hΓ : ∀ s v, s.vertex ∈ vertices → v ∈ vertices →
      hit classOf (color classOf s) v → Γ (qstep s v))
    (k M d B n : Nat) (budget : 1 + (k+1) ≤ M) (hsize : vertices.length ≤ n)
    (atlas : Rep a → Rep a → List (List ℚ))
    (cap : ∀ start ∈ vertices, ∀ e ∈ vertices,
      (atlas start e).length ≤ B ∧ RecordCover a Γ start e (k+1) (atlas start e))
    (gap : B*n < (d-2^M)^(k+1)) :
    vertices.length ≤ d*palette.length := by
  by_contra! hlarge
  obtain ⟨core, hsub, hbal, hlen⟩ := prune (hit classOf) palette vertices d
  have hncore : core.Nodup := hn.sublist hsub
  have hpos : 0 < core.length := by omega
  obtain ⟨start, hs⟩ := List.length_pos_iff_exists_mem.mp hpos
  have ⟨ho,hr,ht,hf⟩ := initial_properties start
  have hu : ∀ s r, core.countP (fun v => decide (term s v = r)) ≤ 1 := by
    intro s r
    have hh := List.nodup_iff_count_le_one.mp (hncore.map (term_injective ha s)) r
    simpa [List.count, Function.comp_def] using hh
  have hd : ∀ s : Frame (Rep a) ℚ, s.vertex ∈ core → ZeroFree s.terms →
      d ≤ core.countP (hit classOf (color classOf s)) := by
    intro s hv _
    rcases hbal _ (hpal s (hsub.subset hv)) with hc | hc
    · have hself := hit_self classOf s
      have hh := List.countP_pos_iff.mpr ⟨_, hv, hself⟩
      omega
    · omega
  have hh := finite_path_bound ratRules (hit classOf) (color classOf) term core M d (k+1) B
    (initial start) hs hf (by simpa [initial] using budget) hd hu
    (atlas start) (fun e he => (cap start (hsub.subset hs) e (hsub.subset he)).1) (by
      rintro ⟨e,rs⟩ hp
      have he := endpoint_in_core (σ := initial start) (p := (e,rs)) hs hp
      have hc := (cap start (hsub.subset hs) e (hsub.subset he)).2
      obtain ⟨qs,hl,hrec,had⟩ := walks_sound classOf Γ core
        (fun s v hs' hv => hΓ s v (hsub.subset hs') (hsub.subset hv))
        k (initial start) hr hs hf hp
      rw [ho, ht] at hrec had
      rw [hrec]
      exact hc qs hl had)
  have hc' := Nat.mul_le_mul_left B (Nat.le_trans hsub.length_le hsize)
  omega

#print axioms positive_step
#print axioms walks_sound
#print axioms finite_estimate_II
end Qiu.FixedDifference.RationalCase
