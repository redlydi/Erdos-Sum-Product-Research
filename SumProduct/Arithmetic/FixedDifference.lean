import Std

/-! A finite kernel for Section 7.2. No external axioms or mathlib required.
The additive proofs are polymorphic: instantiate the elementary laws below in the rationals,
or clear denominators in a finite path and use integers. -/
namespace Qiu.FixedDifference

/-- A class is either absent or strictly larger than the deletion threshold. -/
def Balanced (hit : β → α → Bool) (palette : List β) (vertices : List α) (d : Nat) : Prop :=
  ∀ c ∈ palette, vertices.countP (hit c) = 0 ∨ d < vertices.countP (hit c)

/-- Delete thin classes, charging all remaining members to the class the first time
it is deleted. For two colors with at most m classes each, the charge is at most 2md. -/
theorem prune [DecidableEq β] (hit : β → α → Bool) (palette : List β)
    (vertices : List α) (d : Nat) :
    ∃ core : List α, core.Sublist vertices ∧ Balanced hit palette core d ∧
      vertices.length ≤ core.length + d * palette.length := by
  classical
  by_cases h : Balanced hit palette vertices d
  · exact ⟨vertices, List.Sublist.refl _, h, by omega⟩
  · obtain ⟨c, hc, hsmall⟩ : ∃ c ∈ palette, vertices.countP (hit c) ≤ d := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro k hk
      right
      exact Nat.lt_of_not_ge (fun he => hn ⟨k, hk, he⟩)
    let rest := vertices.filter (fun x => !(hit c x))
    obtain ⟨core, hsub, hbal, hlen⟩ := prune hit (palette.erase c) rest d
    refine ⟨core, hsub.trans List.filter_sublist, ?_, ?_⟩
    · intro k hk
      by_cases he : k = c
      · subst k
        left
        apply List.countP_eq_zero.mpr
        intro a ha
        have hh := (List.mem_filter.mp (hsub.subset ha)).2
        simpa using hh
      · exact hbal k ((List.mem_erase_of_ne he).mpr hk)
    · have hsplit := List.length_eq_countP_add_countP (hit c) (l := vertices)
      have hr : rest.length = vertices.countP (fun x => !hit c x) := List.countP_eq_length_filter.symm
      have hp := List.length_erase_of_mem hc
      have hplen : palette.length = (palette.erase c).length + 1 := by
        have hne : palette ≠ [] := by intro hh; subst palette; simp at hc
        have hpos' := List.length_pos_iff.mpr hne
        omega
      rw [hplen, Nat.mul_add, Nat.mul_one]
      have ee : (fun a => decide (¬hit c a = true)) = (fun x => !(hit c x)) := by
        funext x; cases hit c x <;> rfl
      rw [ee] at hsplit
      omega
termination_by palette.length
decreasing_by
  rw [List.length_erase_of_mem hc]
  have hne : palette ≠ [] := by intro hh; subst palette; simp at hc
  have := List.length_pos_iff.mpr hne
  omega

/-- Elementary additive-group laws actually used for nonsingularity of the path equation. -/
structure AddRules (R : Type) [Add R] [Zero R] [Neg R] : Prop where
  assoc : ∀ a b c : R, a + b + c = a + (b + c)
  comm : ∀ a b : R, a + b = b + a
  zero_add : ∀ a : R, 0 + a = a
  cancel_right : ∀ a b c : R, a + c = b + c → a = b
  eq_neg : ∀ a b : R, a + b = 0 ↔ a = -b

def total [Add R] [Zero R] : List R → R
  | [] => 0
  | a :: xs => a + total xs

/-- A partition of list positions; repeated values are not identified. -/
inductive Split {R : Type} : List R → List R → List R → Prop
  | nil : Split [] [] []
  | left {a : R} {xs ys zs} : Split xs ys zs → Split (a :: xs) (a :: ys) zs
  | right {a : R} {xs ys zs} : Split xs ys zs → Split (a :: xs) ys (a :: zs)

theorem split_symm {xs u v : List R} (h : Split xs u v) : Split xs v u := by
  induction h with
  | nil => exact .nil
  | left h ih => exact .right ih
  | right h ih => exact .left ih

theorem split_total [Add R] [Zero R] [Neg R] (G : AddRules R) {xs u v : List R}
    (h : Split xs u v) : total xs = total u + total v := by
  induction h with
  | nil => exact (G.zero_add 0).symm
  | left h ih => simp only [total, ih, G.assoc]
  | @right a xs u v h ih =>
    simp only [total, ih, ← G.assoc, G.comm a (total u)]

def subsetSums [Add R] [Zero R] : List R → List R
  | [] => [0]
  | a :: xs => subsetSums xs ++ (subsetSums xs).map (fun b => a + b)

theorem num_subset_sums [Add R] [Zero R] (xs : List R) :
    (subsetSums xs).length = 2 ^ xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [subsetSums, ih, Nat.pow_succ, Nat.mul_two]

theorem total_mem_subset_sums [Add R] [Zero R] {xs u v : List R} (h : Split xs u v) :
    total u ∈ subsetSums xs := by
  induction h with
  | nil => simp [total, subsetSums]
  | left h ih => exact List.mem_append_right _ (List.mem_map.mpr ⟨_, ih, rfl⟩)
  | right h ih => exact List.mem_append_left _ ih

def ZeroFree [Add R] [Zero R] (xs : List R) : Prop :=
  ∀ u v, Split xs u v → total u = 0 → u = []

theorem extend_zeroFree [Add R] [Zero R] [Neg R] (G : AddRules R)
    {xs : List R} {a : R} (h : ZeroFree xs)
    (hf : a ∉ (subsetSums xs).map Neg.neg) : ZeroFree (a :: xs) := by
  intro u v hs hz
  cases hs with
  | left ht =>
    exact False.elim (hf (List.mem_map.mpr ⟨_, total_mem_subset_sums ht, ((G.eq_neg _ _).mp hz).symm⟩))
  | right ht => exact h _ _ ht hz

/-- If the previous terms have no vanishing nonempty subsum, closing the equation with
its last term produces a nondegenerate zero equation: only empty or full can vanish. -/
theorem close_nondegenerate [Add R] [Zero R] [Neg R] (G : AddRules R)
    {xs : List R} {z : R} (h : ZeroFree xs) (hz : total (z :: xs) = 0)
    {u v : List R} (hs : Split (z :: xs) u v) (hu : total u = 0) : u = [] ∨ v = [] := by
  have he := split_total G hs
  rw [hz, hu, G.zero_add] at he
  cases hs with
  | left hsub => exact Or.inr (h _ _ (split_symm hsub) he.symm)
  | right hsub => exact Or.inl (h _ _ hsub hu)

/-- A telescoping chain of rescaled differences. Taking the internal terms to be
alternating a*t_i and the final one to be t_m*x_m gives equation (7.5). -/
inductive Chain {R : Type} [Add R] : R → List R → R → Prop
  | stop (b) : Chain b [] b
  | step {u v w : R} {s : R} {ss : List R} :
      u = s + v → Chain v ss w → Chain u (s :: ss) w

theorem telescope [Add R] [Zero R] [Neg R] (G : AddRules R) {u v : R} {ss : List R}
    (h : Chain u ss v) : u = total ss + v := by
  induction h with
  | stop b => exact (G.zero_add b).symm
  | @step u v w s ss hh h ih => rw [hh, ih, total, G.assoc]


/-- Elementary incidence bounds. A key contributes at most B entries, even if keys
or witnesses are counted with multiplicity. -/
def avoid [DecidableEq β] (key : α → β) : List β → List α → List α
  | [], xs => xs
  | b :: bs, xs => avoid key bs (xs.filter (fun x => decide (key x ≠ b)))

theorem mem_avoid [DecidableEq β] {key : α → β} {bs : List β} {xs : List α} {x : α} :
    x ∈ avoid key bs xs ↔ x ∈ xs ∧ key x ∉ bs := by
  induction bs generalizing xs with
  | nil => simp [avoid]
  | cons b bs ih => simp [avoid, ih, and_assoc]

theorem avoid_loss [DecidableEq β] (key : α → β) (bs : List β) (xs : List α) (B : Nat)
    (h : ∀ b, xs.countP (fun x => decide (key x = b)) ≤ B) :
    xs.length ≤ (avoid key bs xs).length + B * bs.length := by
  induction bs generalizing xs with
  | nil => simp [avoid]
  | cons b bs ih =>
    let ys := xs.filter (fun x => decide (key x ≠ b))
    have hsub : ys.Sublist xs := List.filter_sublist
    have hr := ih ys (fun c => Nat.le_trans hsub.countP_le (h c))
    have he := List.length_eq_countP_add_countP (fun x => decide (key x = b)) (l := xs)
    simp only [decide_eq_true_eq] at he
    have hy : ys.length = xs.countP (fun x => decide (key x ≠ b)) :=
      List.countP_eq_length_filter.symm
    have ep : (fun a => decide (¬key a = b)) = (fun x => decide (key x ≠ b)) := rfl
    rw [ep] at he
    have hb := h b
    change xs.length ≤ (avoid key bs ys).length + B * (bs.length + 1)
    rw [Nat.mul_add, Nat.mul_one]
    omega

theorem cover_bound [DecidableEq β] (key : α → β) (bs : List β) (xs : List α) (B : Nat)
    (cap : ∀ b, xs.countP (fun x => decide (key x = b)) ≤ B)
    (cover : ∀ x ∈ xs, key x ∈ bs) : xs.length ≤ B * bs.length := by
  have he : avoid key bs xs = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro x hx
    have ht := mem_avoid.mp hx
    exact ht.2 (cover x ht.1)
  simpa [he] using avoid_loss key bs xs B cap

/-- Ratio rescaling with no division primitive: t_new=t*q, y=q*x. -/
theorem rescale [Mul R] (assoc : ∀ a b c : R, a*b*c = a*(b*c))
    {t q y x : R} (hq : y = q*x) : t*y = (t*q)*x := by rw [hq, assoc]

theorem scaled_step [Mul R] [Add R]
    (dist : ∀ a b c : R, a*(b+c) = a*b+a*c)
    {t x y diff prior : R} (hx : x = diff+y) (hc : prior = t*x) :
    prior = t*diff + t*y := by rw [hc, hx, dist]

def cumul [Mul R] (t : R) : List R → List R
  | [] => []
  | q :: qs => (t*q) :: cumul (t*q) qs

theorem cumul_injective [Mul R]
    (cancel : ∀ a b c : R, a*b = a*c → b=c)
    {t : R} {as bs : List R} (he : cumul t as = cumul t bs) : as = bs := by
  induction as generalizing t bs with
  | nil => cases bs <;> simp_all [cumul]
  | cons q qs ih =>
    cases bs with
    | nil => simp [cumul] at he
    | cons r rs =>
      obtain ⟨h₁,h₂⟩ := List.cons.inj he
      have hh := cancel t q r h₁
      subst r
      rw [ih h₂]

structure Frame (α R : Type) where
  vertex : α
  terms : List R

/-- The state stores the signed terms most recent first; as output we emit the
ordered record of *new* terms and the terminal vertex. -/
def successor (σ : Frame α R) (v : α) (r : R) : Frame α R := ⟨v, r :: σ.terms⟩

def choices [DecidableEq R] [Add R] [Zero R] [Neg R]
    (hit : β → α → Bool) (color : Frame α R → β) (term : Frame α R → α → R)
    (core : List α) (σ : Frame α R) : List α :=
  avoid (term σ) ((subsetSums σ.terms).map Neg.neg) (core.filter (hit (color σ)))

def records [DecidableEq R] [Add R] [Zero R] [Neg R]
    (hit : β → α → Bool) (color : Frame α R → β) (term : Frame α R → α → R)
    (core : List α) : Nat → Frame α R → List (α × List R)
  | 0, σ => [(σ.vertex, [])]
  | k+1, σ => (choices hit color term core σ).flatMap fun v =>
      (records hit color term core k (successor σ v (term σ v))).map
        (fun p => (p.1, term σ v :: p.2))

theorem flatMap_lb (xs : List α) (f : α → List β) (K : Nat)
    (h : ∀ x ∈ xs, K ≤ (f x).length) : xs.length * K ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    simpa [List.flatMap_cons, Nat.succ_mul, Nat.add_comm] using Nat.add_le_add h2 h1

theorem choices_degree [DecidableEq R] [Add R] [Zero R] [Neg R]
    {hit : β → α → Bool} {color : Frame α R → β} {term : Frame α R → α → R}
    {core : List α} {σ : Frame α R} {d : Nat}
    (deg : d ≤ core.countP (hit (color σ)))
    (uniq : ∀ r, core.countP (fun v => decide (term σ v = r)) ≤ 1) :
    d - 2 ^ σ.terms.length ≤ (choices hit color term core σ).length := by
  have hs : (core.filter (hit (color σ))).Sublist core := List.filter_sublist
  have hh := avoid_loss (term σ) ((subsetSums σ.terms).map Neg.neg)
    (core.filter (hit (color σ))) 1 (fun r => Nat.le_trans hs.countP_le (uniq r))
  rw [List.length_map, num_subset_sums, Nat.one_mul, ← List.countP_eq_length_filter] at hh
  change _ ≤ (avoid _ _ _).length
  omega

theorem records_lower [DecidableEq R] [Add R] [Zero R] [Neg R]
    (G : AddRules R) (hit : β → α → Bool) (color : Frame α R → β)
    (term : Frame α R → α → R) (core : List α) (M d : Nat)
    (deg : ∀ σ, σ.vertex ∈ core → ZeroFree σ.terms → d ≤ core.countP (hit (color σ)))
    (uniq : ∀ σ r, core.countP (fun v => decide (term σ v = r)) ≤ 1)
    (k : Nat) (σ : Frame α R) (hv : σ.vertex ∈ core) (hf : ZeroFree σ.terms)
    (budget : σ.terms.length + k ≤ M) :
    (d-2^M)^k ≤ (records hit color term core k σ).length := by
  induction k generalizing σ with
  | zero => simp [records]
  | succ k ih =>
    let cs := choices hit color term core σ
    have hchoices := choices_degree (term := term) (deg σ hv hf) (uniq σ)
    have hpow : 2^σ.terms.length ≤ 2^M := Nat.pow_le_pow_right (by decide) (by omega)
    have hc : d-2^M ≤ cs.length := by change _ ≤ (choices ..).length; omega
    let f := fun v => (records hit color term core k (successor σ v (term σ v))).map
      (fun p => (p.1, term σ v :: p.2))
    have hb : ∀ v ∈ cs, (d-2^M)^k ≤ (f v).length := by
      intro v hmem
      have hh := mem_avoid.mp hmem
      have hgood := extend_zeroFree G hf hh.2
      have hn := ih (successor σ v (term σ v)) (List.mem_filter.mp hh.1).1 hgood
        (by simp [successor]; omega)
      simpa [f] using hn
    have hl := flatMap_lb cs f ((d-2^M)^k) hb
    rw [Nat.pow_succ, Nat.mul_comm]
    exact Nat.le_trans (Nat.mul_le_mul_right _ hc) hl


/-- Counting a marked output along all branches by comparison with a predicate on the
branches. This avoids an entropy-to-cardinality assumption on a multiset of paths. -/
theorem flatMap_upper (xs : List α) (f : α → List β) (p : β → Bool) (q : α → Bool)
    (h : ∀ a ∈ xs, (f a).countP p ≤ (if q a then 1 else 0)) :
    (xs.flatMap f).countP p ≤ xs.countP q := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    simpa [List.flatMap_cons, List.countP_cons, Nat.add_comm] using Nat.add_le_add h2 h1

theorem avoid_sublist [DecidableEq β] (key : α → β) (bs : List β) (xs : List α) :
    (avoid key bs xs).Sublist xs := by
  induction bs generalizing xs with
  | nil => exact List.Sublist.refl _
  | cons b bs ih => exact (ih _).trans List.filter_sublist

/-- Distinct walks from the same start cannot produce the same ordered term record.
The hypothesis says that, from a current frame, one new term picks at most one vertex. -/
theorem records_unique [DecidableEq R] [Add R] [Zero R] [Neg R]
    (hit : β → α → Bool) (color : Frame α R → β)
    (term : Frame α R → α → R) (core : List α)
    (uniq : ∀ σ r, core.countP (fun v => decide (term σ v = r)) ≤ 1) :
    ∀ k σ (rs : List R),
      (records hit color term core k σ).countP (fun p => decide (p.2 = rs)) ≤ 1 := by
  intro k
  induction k with
  | zero => intro σ rs; simp [records]; split <;> omega
  | succ k ih =>
    intro σ rs
    let cs := choices hit color term core σ
    let f := fun v => (records hit color term core k (successor σ v (term σ v))).map
      (fun p => (p.1, term σ v :: p.2))
    have hsub : cs.Sublist core := (avoid_sublist ..).trans List.filter_sublist
    cases rs with
    | nil =>
      apply Nat.le_trans (flatMap_upper cs f _ (fun _ => false) ?_)
      · simp
      · intro v _
        apply Nat.le_of_eq
        simp [f, Function.comp_def]
    | cons r rs =>
      apply Nat.le_trans (flatMap_upper cs f _ (fun v => decide (term σ v = r)) ?_)
        (Nat.le_trans hsub.countP_le (uniq σ r))
      intro v _
      by_cases he : term σ v = r
      · simpa [f, Function.comp_def, he] using ih (successor σ v (term σ v)) rs
      · simp [f, Function.comp_def, he]

theorem endpoint_in_core [DecidableEq R] [Add R] [Zero R] [Neg R]
    {hit : β → α → Bool} {color : Frame α R → β} {term : Frame α R → α → R}
    {core : List α} {k : Nat} {σ : Frame α R} (hv : σ.vertex ∈ core)
    {p : α × List R} (hp : p ∈ records hit color term core k σ) : p.1 ∈ core := by
  induction k generalizing σ p with
  | zero =>
    simp only [records, List.mem_singleton] at hp
    simpa [hp] using hv
  | succ k ih =>
    obtain ⟨v,hv',hm⟩ := List.mem_flatMap.mp hp
    obtain ⟨p',hp',rfl⟩ := List.mem_map.mp hm
    exact ih (p := p') ((List.mem_filter.mp (mem_avoid.mp hv').1).1) hp'

/-- The finite path bound behind (2.4). The named oracle supplies lists of admissible
nondegenerate records for a fixed endpoint (the input from Proposition 7.1).
No assumption bounds the number of paths: uniqueness and branching were proved above. -/
theorem finite_path_bound [DecidableEq α] [DecidableEq R] [Add R] [Zero R] [Neg R]
    (G : AddRules R) (hit : β → α → Bool) (color : Frame α R → β)
    (term : Frame α R → α → R) (core : List α) (M d k B : Nat)
    (σ : Frame α R) (hv : σ.vertex ∈ core) (hf : ZeroFree σ.terms)
    (budget : σ.terms.length + k ≤ M)
    (deg : ∀ s, s.vertex ∈ core → ZeroFree s.terms → d ≤ core.countP (hit (color s)))
    (uniq : ∀ s r, core.countP (fun v => decide (term s v = r)) ≤ 1)
    (allowed : α → List (List R)) (hB : ∀ e ∈ core, (allowed e).length ≤ B)
    (hon : ∀ p ∈ records hit color term core k σ, p.2 ∈ allowed p.1) :
    (d-2^M)^k ≤ B * core.length := by
  let ps := records hit color term core k σ
  have hu := records_unique hit color term core uniq k σ
  have hub : ∀ e : α, ps.countP (fun p => decide (p.1 = e)) ≤ B := by
    intro e
    by_cases he : e ∈ core
    · let fs := ps.filter (fun p => decide (p.1 = e))
      have hs : fs.Sublist ps := List.filter_sublist
      have hh := cover_bound (fun p : α × List R => p.2) (allowed e) fs 1
        (fun r => Nat.le_trans hs.countP_le (hu r)) (by
          intro p hp
          obtain ⟨hm,hk⟩ := List.mem_filter.mp hp
          have hh' : p.1 = e := of_decide_eq_true hk
          simpa [hh'] using hon p hm)
      rw [List.countP_eq_length_filter]
      exact Nat.le_trans (by simpa [fs] using hh) (hB e he)
    · have hzero : ps.countP (fun p => decide (p.1 = e)) = 0 := by
        apply List.countP_eq_zero.mpr
        intro p hp hh
        have hh' : p.1 = e := of_decide_eq_true hh
        exact he (hh' ▸ endpoint_in_core hv hp)
      omega
  have hsup := cover_bound (fun p : α × List R => p.1) core ps B hub
    (fun p hp => endpoint_in_core hv hp)
  exact Nat.le_trans (records_lower G hit color term core M d deg uniq k σ hv hf budget) hsup


#print axioms prune
#print axioms close_nondegenerate
#print axioms telescope
#print axioms cumul_injective
#print axioms finite_path_bound
end Qiu.FixedDifference
