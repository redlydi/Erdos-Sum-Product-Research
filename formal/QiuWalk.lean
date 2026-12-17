import Std

/-! Finite weighted-walk ingredients of Qiu §§4.2–4.4. Scalar weights are
natural numbers: a finite family of rational transition probabilities with a
common denominator q is represented EXACTLY by its numerators, never rounded.
The arithmetic estimates and smoothing construction are not proved here. -/
namespace QiuWalk

def tot (v : List α) (f : α → Nat) : Nat :=
  match v with
  | [] => 0
  | a :: as => f a + tot as f

private theorem tot_congr (v : List α) {f g : α → Nat}
    (h : ∀ a ∈ v, f a = g a) : tot v f = tot v g := by
  induction v with
  | nil => rfl
  | cons a xs ih => simp only [tot]; rw [h a (by simp), ih (by intro x hx; exact h x (by simp [hx]))]

private theorem tot_mono (v : List α) {f g : α → Nat}
    (h : ∀ a ∈ v, f a ≤ g a) : tot v f ≤ tot v g := by
  induction v with
  | nil => exact Nat.le_refl _
  | cons a xs ih => exact Nat.add_le_add (h a (by simp)) (ih (by intro x hx; exact h x (by simp [hx])))

@[simp] private theorem tot_zero (v : List α) : tot v (fun _ => 0) = 0 := by
  induction v <;> simp [tot, *]

private theorem tot_add (v : List α) (f g : α → Nat) :
    tot v (fun a => f a + g a) = tot v f + tot v g := by
  induction v <;> simp [tot, *, Nat.add_assoc, Nat.add_left_comm]

private theorem tot_const (v : List α) (c : Nat) : tot v (fun _ => c) = v.length*c := by
  induction v <;> simp [tot, *, Nat.add_mul, Nat.add_comm]

private theorem tot_scale (v : List α) (c : Nat) (f : α → Nat) :
    tot v (fun a => c*f a) = c*tot v f := by
  induction v <;> simp [tot, *, Nat.mul_add]

private theorem tot_swap (v : List α) (u : List β) (f : α → β → Nat) :
    tot v (fun a => tot u (f a)) = tot u (fun b => tot v (fun a => f a b)) := by
  induction v with
  | nil => simp [tot]
  | cons a xs ih => simp only [tot, tot_add, ih]

def advance (v : List α) (m : α → Nat) (K : α → α → Nat) (y : α) : Nat :=
  tot v (fun x => m x * K x y)

/-- Column substochasticity dominates the surviving mass at every vertex,
even if some of the incoming path mass was pruned based on the full history. -/
theorem column_cap (v : List α) (m next : α → Nat) (K : α → α → Nat) (b q : Nat)
    (hm : ∀ x ∈ v, m x ≤ b) (hcol : ∀ y ∈ v, tot v (fun x => K x y) ≤ q)
    (hkill : ∀ y ∈ v, next y ≤ advance v m K y) : ∀ y ∈ v, next y ≤ b*q := by
  intro y hy
  calc next y ≤ advance v m K y := hkill _ hy
       _ ≤ tot v (fun x => b*K x y) := tot_mono _ (by intro x hx; exact Nat.mul_le_mul_right _ (hm x hx))
       _ = b * tot v (fun x => K x y) := tot_scale ..
       _ ≤ b*q := Nat.mul_le_mul_left _ (hcol _ hy)

private theorem mass_account (v : List α) (m : α → Nat) (K : α → α → Nat)
    (d : α → Nat) (q : Nat) (hrow : ∀ x ∈ v, tot v (K x) + d x = q) :
    tot v (advance v m K) + tot v (fun x => m x*d x) = q*tot v m := by
  unfold advance
  rw [tot_swap, ← tot_add, ← tot_scale]
  apply tot_congr
  intro x hx
  rw [tot_scale, ← Nat.mul_add, hrow x hx, Nat.mul_comm]

/-- A common-denominator form of the union bound on ordinary failures and
history-dependent pruning. m 0 = 1 at each vertex, not normalized by |D|.
At time t the unpruned step has denominator q; d t x is its row deficit;
the total numerator removed AFTER the step is at most q^t * g. -/
theorem survival_lower (v : List α) (m : Nat → α → Nat) (K : Nat → α → α → Nat)
    (d : Nat → α → Nat) (q f g T : Nat)
    (h0 : ∀ x ∈ v, m 0 x = 1)
    (hrow : ∀ t < T, ∀ x ∈ v, tot v (K t x) + d t x = q)
    (hcol : ∀ t < T, ∀ y ∈ v, tot v (fun x => K t x y) ≤ q)
    (hlocal : ∀ t < T, ∀ y ∈ v, m (t+1) y ≤ advance v (m t) (K t) y)
    (hf : ∀ t < T, tot v (d t) ≤ f)
    (hg : ∀ t < T, tot v (advance v (m t) (K t)) ≤ tot v (m (t+1)) + q^t*g) :
    v.length*q^(T+1) ≤ q*tot v (m T) + T*(f+g)*q^T := by
  have loop : ∀ t ≤ T, (∀ x ∈ v, m t x ≤ q^t) ∧
      v.length*q^(t+1) ≤ q*tot v (m t) + t*(f+g)*q^t := by
    intro t; induction t with
    | zero =>
      intro _; constructor
      · intro x hx; simp [h0 x hx]
      · rw [tot_congr v h0, tot_const]; simp [Nat.mul_comm]
    | succ t ih =>
      intro ht; have h : t < T := by omega
      obtain ⟨hb, hi⟩ := ih (by omega)
      constructor
      · rw [Nat.pow_succ]; exact column_cap v _ _ _ _ q hb (hcol t h) (hlocal t h)
      · have hd : tot v (fun x => m t x*d t x) ≤ q^t*f := by
          calc _ ≤ tot v (fun x => q^t*d t x) := tot_mono _ (by intro x hx; exact Nat.mul_le_mul_right _ (hb x hx))
               _ = _ := tot_scale ..
               _ ≤ _ := Nat.mul_le_mul_left _ (hf t h)
        have hs : q*tot v (m t) ≤ tot v (m (t+1)) + (f+g)*q^t := by
          rw [← mass_account v (m t) (K t) (d t) q (hrow t h), Nat.add_mul f g, Nat.mul_comm f, Nat.mul_comm g]
          have := hg t h; omega
        calc v.length*q^(t+1+1) = (v.length*q^(t+1))*q := by rw [Nat.pow_succ q (t+1), Nat.mul_assoc]
             _ ≤ (q*tot v (m t) + t*(f+g)*q^t)*q := Nat.mul_le_mul_right _ hi
             _ ≤ (tot v (m (t+1)) + (f+g)*q^t + t*(f+g)*q^t)*q := Nat.mul_le_mul_right _ (Nat.add_le_add_right hs _)
             _ = _ := by simp only [Nat.succ_mul, Nat.add_mul, Nat.pow_succ]; ac_rfl
  exact (loop T (Nat.le_refl _)).2

end QiuWalk

namespace QiuWalk

/-- A rational dilation, with a chosen (not necessarily reduced) representation. -/
structure Ratio where
  num : Int
  den : Int
  hn : num ≠ 0
  hd : den ≠ 0
  deriving DecidableEq

abbrev Hist := List (Ratio × Int)
def ratios (p : Hist) := p.map Prod.fst

def denProd : List Ratio → Int
  | [] => 1
  | r :: rs => r.den * denProd rs

def numProd : List Ratio → Int
  | [] => 1
  | r :: rs => r.num * numProd rs

private theorem den_nz (rs : List Ratio) : denProd rs ≠ 0 := by
  induction rs with
  | nil => decide
  | cons r rs ih => intro h; rcases Int.mul_eq_zero.mp h with h | h
                    · exact r.hd h
                    · exact ih h

/-- Endpoint numerator; most recent step comes first. The endpoint is
`out x p / denProd (ratios p)` over ℚ. All starting points and translations
in a finite rational walk can be rescaled to integers by a common denominator. -/
def out (x : Int) : Hist → Int
  | [] => x
  | (r,h)::p => r.num * out x p + denProd (r :: ratios p) * h

private theorem endpoint_affine (x : Int) (p : Hist) :
    out x p = numProd (ratios p)*x + out 0 p := by
  induction p with
  | nil => simp [out, ratios, numProd]
  | cons a p ih => obtain ⟨r,h⟩ := a; simp only [out,ratios,List.map_cons,numProd] at *
                   rw [ih, Int.mul_add, Int.mul_assoc]; omega

def good (H : Int → Prop) (p : Hist) := ∀ a ∈ p, H a.2

/-- Formula (4.8), with exactly the reachable prefix translations and with
 denominators cleared; refers to NO injectivity or endpoint enumeration. -/
def separated (H : Int → Prop) : List Ratio → Prop
  | [] => True
  | r :: rs => separated H rs ∧
      ∀ p p' : Hist, ratios p = rs → ratios p' = rs → good H p → good H p' →
        ∀ h h', H h → H h' →
        r.num * (out 0 p - out 0 p') = denProd (r::rs) * (h'-h) →
        r.num * (out 0 p - out 0 p') = 0

private theorem head_good {H a p} (h : good H (a::p)) : H a.2 := h _ (by simp)
private theorem tail_good {H a p} (h : good H (a::p)) : good H p :=
  fun b hb => h b (List.mem_cons_of_mem _ hb)

/-- The nonresonance exclusion (4.8) gives the decoding claim (4.9). -/
theorem decode {H : Int → Prop} (rs : List Ratio) (hs : separated H rs)
    (p p' : Hist) (hp : ratios p = rs) (hp' : ratios p' = rs)
    (hg : good H p) (hg' : good H p') (he : out 0 p = out 0 p') : p = p' := by
  induction rs generalizing p p' with
  | nil => cases p <;> cases p' <;> simp_all [ratios]
  | cons r rs ih =>
    cases p with
    | nil => simp [ratios] at hp
    | cons a p =>
      cases p' with
      | nil => simp [ratios] at hp'
      | cons a' p' =>
        obtain ⟨r₁,h⟩ := a; obtain ⟨r₂,h'⟩ := a'
        change r₁ :: ratios p = r :: rs at hp
        change r₂ :: ratios p' = r :: rs at hp'
        obtain ⟨rfl,hp1⟩ := List.cons.inj hp
        obtain ⟨rfl,hp2⟩ := List.cons.inj hp'
        simp only [out, hp1, hp2] at he
        have eq : r₂.num * (out 0 p - out 0 p') = denProd (r₂::rs) * (h'-h) := by
          rw [Int.mul_sub, Int.mul_sub]; omega
        have z := hs.2 p p' hp1 hp2 (tail_good hg) (tail_good hg') h h' (head_good hg) (head_good hg') eq
        have ep : out 0 p = out 0 p' := by
          rcases Int.mul_eq_zero.mp z with hz | hz
          · exact False.elim (r₂.hn hz)
          · omega
        have eh : h = h' := by
          have hz := eq.symm.trans z
          rcases Int.mul_eq_zero.mp hz with hz | hz
          · exact False.elim (den_nz _ hz)
          · omega
        rw [ih hs.1 p p' hp1 hp2 (tail_good hg) (tail_good hg') ep, eh]

/-- Equality of endpoints for a fixed start and multiplier sequence implies
 equality of paths, not just of the total displacement. -/
theorem decode_from_endpoints {H : Int → Prop} {p p' : Hist} (x : Int)
    (hs : separated H (ratios p)) (hr : ratios p' = ratios p)
    (hg : good H p) (hg' : good H p') (he : out x p = out x p') : p = p' := by
  rw [endpoint_affine x p, endpoint_affine x p', hr] at he
  exact decode _ hs p p' rfl hr hg hg' (by omega)

end QiuWalk

namespace QiuWalk

private theorem tot_append (l u : List α) (f : α → Nat) : tot (l ++ u) f = tot l f + tot u f := by
  induction l <;> simp [tot, *,Nat.add_assoc]

private theorem tot_map (l : List α) (g : α → β) (f : β → Nat) :
    tot (l.map g) f = tot l (fun a => f (g a)) := by induction l <;> simp [tot, *]

private theorem tot_flat (l : List α) (g : α → List β) (f : β → Nat) :
    tot (l.flatMap g) f = tot l (fun a => tot (g a) f) := by induction l <;> simp [tot,tot_append, *]

private theorem inj_weight [DecidableEq β] (l : List α) (u : List β)
    (key : α → β) (w : β → Nat) (huniq : (l.map key).Nodup)
    (hin : ∀ a ∈ l, key a ∈ u) : tot l (fun a => w (key a)) ≤ tot u w := by
  induction l generalizing u with
  | nil => exact Nat.zero_le _
  | cons a xs ih =>
    have hm := hin a (by simp)
    obtain ⟨l₁,l₂,_,he,_⟩ := List.exists_erase_eq hm
    have hnd := List.nodup_cons.mp huniq
    have hsub : ∀ b ∈ xs, key b ∈ l₁ ++ l₂ := by
      intro b hb
      have h := hin b (by simp [hb]); rw [he] at h
      have hne : key b ≠ key a := by intro ee; exact hnd.1 (ee ▸ List.mem_map.mpr ⟨b,hb,rfl⟩)
      simpa [List.mem_append,hne] using h
    have ht := ih _ hnd.2 hsub
    rw [he, tot_append,tot,tot]; rw [tot_append] at ht; omega

def words (R : List α) : Nat → List (List α)
  | 0 => [[]]
  | k+1 => R.flatMap (fun r => (words R k).map (r::·))

def prodW (w : α → Nat) : List α → Nat
  | [] => 1
  | r :: rs => w r * prodW w rs

private theorem mem_words (R : List α) (s : List α) (h : ∀ r ∈ s, r ∈ R) : s ∈ words R s.length := by
  induction s with
  | nil => simp [words]
  | cons r rs ih => apply List.mem_flatMap.mpr; refine ⟨r,h r (by simp),List.mem_map.mpr ?_⟩
                    exact ⟨rs,ih (by intro a ha; exact h a (by simp [ha])),rfl⟩

/-- The extension from surviving multiplier sequences to ALL sequences
 factorizes the k-fold weighted sum. -/
theorem words_partition (R : List α) (w : α → Nat) (k : Nat) :
    tot (words R k) (prodW w) = (tot R w)^k := by
  induction k with
  | zero => simp [words,tot,prodW]
  | succ k ih =>
    rw [words,tot_flat]; simp only [tot_map,prodW,tot_scale,ih]
    calc _ = tot R (fun r => (tot R w)^k * w r) := tot_congr _ (by intro r _; exact Nat.mul_comm ..)
         _ = _ := by rw [tot_scale,Nat.pow_succ]

private theorem nodup_enc (l : List α) (f : α → β) (h : l.Nodup)
    (hinj : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a xs ih =>
    have hu := List.nodup_cons.mp h
    apply List.nodup_cons.mpr; constructor
    · intro hm; obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have e := hinj b (by simp [hb]) a (by simp) he
      exact hu.1 (e ▸ hb)
    · exact ih hu.2 (by intro a ha b hb; exact hinj a (by simp [ha]) b (by simp [hb]))

/-- §4.4 upper bound (4.11), at one fixed start. `endpt` is the actual
endpoint in scaled integer coordinates, NOT a path code. The required lift
identity expresses the affine recurrence in cleared-denominator coordinates.
The upper bound follows from the raw local weight bounds, nonresonance, and
summation, with no hypothesis bounding the number of paths per code. -/
theorem survival_upper (H : Int → Prop) (x : Int) (D : List Int) (R : List Ratio)
    (paths : List Hist) (hpnd : paths.Nodup) (endpt : Hist → Int)
    (mass : Hist → Nat) (w : Ratio → Nat) (k P : Nat)
    (hgood : ∀ p ∈ paths, good H p ∧ separated H (ratios p))
    (hr : ∀ p ∈ paths, (ratios p).length = k ∧ ∀ r ∈ ratios p, r ∈ R)
    (he : ∀ p ∈ paths, endpt p ∈ D ∧ out x p = denProd (ratios p)*endpt p)
    (hm : ∀ p ∈ paths, mass p ≤ P^k * prodW w (ratios p)) :
    tot paths mass ≤ D.length * P^k * (tot R w)^k := by
  let key := fun p : Hist => (endpt p,ratios p)
  let U := D.flatMap (fun e => (words R k).map (fun rs => (e,rs)))
  let W := fun z : Int × List Ratio => P^k * prodW w z.2
  have hu : (paths.map key).Nodup := by
    apply nodup_enc _ _ hpnd; intro a ha b hb h
    have e : endpt a = endpt b := congrArg Prod.fst h
    have s : ratios a = ratios b := congrArg Prod.snd h
    apply decode_from_endpoints x (hgood _ ha).2 s.symm (hgood _ ha).1 (hgood _ hb).1
    rw [(he _ ha).2,(he _ hb).2,e,s]
  have hs : ∀ p ∈ paths, key p ∈ U := by
    intro p hp; apply List.mem_flatMap.mpr; refine ⟨endpt p,(he _ hp).1,List.mem_map.mpr ?_⟩
    have h := mem_words R (ratios p) (hr _ hp).2
    rw [(hr _ hp).1] at h; exact ⟨ratios p,h,rfl⟩
  calc tot paths mass ≤ tot paths (fun p => W (key p)) := tot_mono _ hm
       _ ≤ tot U W := inj_weight paths U key W hu hs
       _ = _ := by simp only [U,W,tot_flat,tot_map,tot_scale,words_partition,tot_const,Nat.mul_assoc,Nat.mul_left_comm]

#print axioms column_cap
#print axioms survival_lower
#print axioms decode_from_endpoints
#print axioms words_partition
#print axioms survival_upper
end QiuWalk

namespace QiuWalk

/-- Finite data at a fixed scale. `admissible` below contains only local
hypotheses and the compatibility of the two ways of indexing surviving paths.
There is deliberately NO implication from Vojta or the smoothing lemmas to
these data in this file. -/
structure RoundData where
  vertices : List Int
  multipliers : List Ratio
  H : Int → Prop
  rounds : Nat
  denominator : Nat
  transCap : Nat
  rowBudget : Nat
  pruneBudget : Nat
  m : Nat → Int → Nat
  K : Nat → Int → Int → Nat
  deficit : Nat → Int → Nat
  weight : Ratio → Nat
  paths : Int → List Hist
  destination : Int → Hist → Int
  pathMass : Int → Hist → Nat

structure Admissible (s : RoundData) : Prop where
  nonempty : 0 < s.vertices.length
  den_pos : 0 < s.denominator
  initial : ∀ x ∈ s.vertices, s.m 0 x = 1
  row : ∀ t < 2*s.rounds, ∀ x ∈ s.vertices,
    tot s.vertices (s.K t x) + s.deficit t x = s.denominator
  col : ∀ t < 2*s.rounds, ∀ y ∈ s.vertices, tot s.vertices (fun x => s.K t x y) ≤ s.denominator
  killed : ∀ t < 2*s.rounds, ∀ y ∈ s.vertices, s.m (t+1) y ≤ advance s.vertices (s.m t) (s.K t) y
  row_loss : ∀ t < 2*s.rounds, tot s.vertices (s.deficit t) ≤ s.rowBudget
  prune_loss : ∀ t < 2*s.rounds, tot s.vertices (advance s.vertices (s.m t) (s.K t)) ≤
    tot s.vertices (s.m (t+1)) + s.denominator^t*s.pruneBudget
  unique_listing : ∀ x ∈ s.vertices, (s.paths x).Nodup
  nonresonant : ∀ x ∈ s.vertices, ∀ p ∈ s.paths x, good s.H p ∧ separated s.H (ratios p)
  ratio_alphabet : ∀ x ∈ s.vertices, ∀ p ∈ s.paths x,
    (ratios p).length = s.rounds ∧ ∀ r ∈ ratios p, r ∈ s.multipliers
  ends : ∀ x ∈ s.vertices, ∀ p ∈ s.paths x, s.destination x p ∈ s.vertices ∧
    out x p = denProd (ratios p)*s.destination x p
  per_path : ∀ x ∈ s.vertices, ∀ p ∈ s.paths x,
    s.pathMass x p ≤ s.transCap^s.rounds * prodW s.weight (ratios p)
  reindex : tot s.vertices (s.m (2*s.rounds)) = tot s.vertices (fun x => tot (s.paths x) (s.pathMass x))

/-- Finite form of Qiu's (4.10) vs (4.11). Numerators scale by q^(2k)
for k rounds. `ordinary` leaves at least half the initial uniform mass;
`opposite` forces strictly less than half from each start. The local-to-global
inequalities and their incompatibility are proved, not additional arguments. -/
theorem no_walk (s : RoundData) (a : Admissible s)
    (ordinary : 2*(2*s.rounds)*(s.rowBudget+s.pruneBudget) ≤ s.vertices.length*s.denominator)
    (opposite : 2*(s.vertices.length*s.transCap^s.rounds*(tot s.multipliers s.weight)^s.rounds)
      < s.denominator^(2*s.rounds)) : False := by
  let N := s.vertices.length
  let q := s.denominator
  let T := 2*s.rounds
  let E := s.rowBudget+s.pruneBudget
  let U := N*s.transCap^s.rounds*(tot s.multipliers s.weight)^s.rounds
  let S := tot s.vertices (s.m T)
  have low : N*q^(T+1) ≤ q*S+T*E*q^T :=
    survival_lower _ _ _ _ _ _ _ _ a.initial a.row a.col a.killed a.row_loss a.prune_loss
  have high : S ≤ N*U := by
    change tot s.vertices (s.m (2*s.rounds)) ≤ _
    rw [a.reindex, ← tot_const]
    apply tot_mono; intro x hx
    exact survival_upper s.H x _ _ _ (a.unique_listing _ hx) _ _ _ _ _ (a.nonresonant _ hx)
      (a.ratio_alphabet _ hx) (a.ends _ hx) (a.per_path _ hx)
  have e : 2*(T*E*q^T) ≤ N*q^(T+1) := by
    calc 2*(T*E*q^T) = (2*T*E)*q^T := by ac_rfl
         _ ≤ (N*q)*q^T := Nat.mul_le_mul_right _ ordinary
         _ = _ := by rw [Nat.pow_succ]; ac_rfl
  have u : 2*(q*S) < N*q^(T+1) := by
    calc 2*(q*S) ≤ 2*(q*(N*U)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ high)
         _ = (N*q)*(2*U) := by ac_rfl
         _ < (N*q)*q^T := Nat.mul_lt_mul_of_pos_left opposite (Nat.mul_pos a.nonempty a.den_pos)
         _ = _ := by rw [Nat.pow_succ]; ac_rfl
  omega

#print axioms no_walk
end QiuWalk
