import Lean

/-! Arithmetic audit of X. Qiu, §§13.3 and 14.6. Core Lean 4.19 (no Mathlib).
Rational translations in a finite instance can be cleared to integer data; the
theorems below are stated over the resulting integers. -/
namespace QiuSampling

def total (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum
@[simp] theorem total_nil (f : α → Nat) : total [] f = 0 := rfl
@[simp] theorem total_cons (x : α) (xs : List α) (f : α → Nat) :
    total (x::xs) f = f x + total xs f := rfl

theorem total_congr {f g : α → Nat} (xs : List α)
    (h : ∀ x ∈ xs, f x = g x) : total xs f = total xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [total_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem total_mono {f g : α → Nat} (xs : List α)
    (h : ∀ x ∈ xs, f x ≤ g x) : total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem total_const (xs : List α) (c : Nat) :
    total xs (fun _ => c) = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem total_add (xs : List α) (f g : α → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem total_mulL (xs : List α) (k : Nat) (f : α → Nat) :
    total xs (fun x => k * f x) = k * total xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem total_mulR (xs : List α) (f : α → Nat) (k : Nat) :
    total xs (fun x => f x * k) = total xs f * k := by
  simpa only [Nat.mul_comm _ k] using total_mulL xs k f

theorem swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    total xs (fun x => total ys (f x)) =
    total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [total_const]
  | cons x xs ih => simp [ih, total_add]

theorem total_prod (xs : List α) (ys : List β) (f : α → Nat) (g : β → Nat) :
    total xs f * total ys g = total xs (fun x => total ys (fun y => f x * g y)) := by
  simp only [total_mulL, total_mulR]

theorem total_append (xs ys : List α) (f : α → Nat) :
    total (xs++ys) f = total xs f + total ys f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc]

theorem total_flatMap (xs : List α) (ys : α → List β) (f : β → Nat) :
    total (xs.flatMap ys) f = total xs (fun x => total (ys x) f) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [total_append, ih]

theorem total_map (xs : List α) (g : α → β) (f : β → Nat) :
    total (xs.map g) f = total xs (fun x => f (g x)) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

private theorem amgm (a b : Nat) : 2 * (a*b) ≤ a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm k a]
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm k b]
    omega

/-- Finite Cauchy-Schwarz, with integral weights and no divisions. -/
theorem cauchy (xs : List α) (f : α → Nat) :
    total xs f * total xs f ≤ xs.length * total xs (fun x => f x * f x) := by
  have H := total_mono xs (f := fun x => total xs (fun y => 2 * (f x * f y)))
    (g := fun x => total xs (fun y => f x*f x + f y*f y))
    (fun x _ => total_mono xs (fun y _ => amgm (f x) (f y)))
  let q := fun x => f x*f x
  change total xs (fun x => total xs (fun y => 2 * (f x*f y))) ≤
    total xs (fun x => total xs (fun y => q x + q y)) at H
  simp only [total_add, total_const, total_mulL, total_mulR] at H
  change total xs f * total xs f ≤ xs.length * total xs q
  omega

/-- For a list of distinct vertices, a specified endpoint is counted once. -/
theorem point_total (xs : List Int) (hxs : xs.Nodup) (t : Int) :
    total xs (fun z => if z = t then 1 else 0) = if t ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨ha, hn⟩ := List.nodup_cons.mp hxs
    by_cases h : a = t
    · subst t; simp [ha, ih hn]
    · have h' : t ≠ a := Ne.symm h
      simp [h, h', ih hn]

def hit (d x z : Int) : Nat := if z = x + d then 1 else 0
def overlap (U : List Int) (d : Int) : Nat :=
  total U (fun x => total U (hit d x))
def enddeg (U ds : List Int) (z : Int) : Nat :=
  total ds (fun d => total U (fun x => hit d x z))
def mass (U ds : List Int) : Nat := total U (enddeg U ds)

theorem mass_eq (U ds : List Int) : mass U ds = total ds (overlap U) := by
  unfold mass enddeg overlap
  rw [swap]
  apply total_congr
  intro d _
  exact swap U U (fun z x => hit d x z)

theorem common_end (U : List Int) (hu : U.Nodup) (d e x w : Int) :
    total U (fun z => hit d x z * hit e w z) ≤ hit (d-e) x w := by
  by_cases h : w = x+(d-e)
  · have H := total_mono U (f := fun z => hit d x z * hit e w z)
      (g := fun z => if z = x+d then 1 else 0) (by
        intro z _; simp only [hit]; split <;> split <;> simp_all)
    rw [point_total U hu] at H
    rw [show hit (d-e) x w = 1 from if_pos h]; split at H <;> omega
  · have hne : x+d ≠ w+e := by omega
    have H := total_congr U (f := fun z => hit d x z * hit e w z)
      (g := fun _ => 0) (by
        intro z _; simp only [hit]; split <;> split <;> simp_all)
    rw [H, total_const, Nat.mul_zero]; exact Nat.zero_le _

/-- Endpoints paired at a common midpoint force the signed difference d-e. -/
theorem energy_doubling (U ds : List Int) (hu : U.Nodup) :
    total U (fun z => enddeg U ds z * enddeg U ds z) ≤
    total ds (fun d => total ds (fun e => overlap U (d-e))) := by
  let F := fun (z d e x w : Int) => hit d x z * hit e w z
  have E (z : Int) : enddeg U ds z * enddeg U ds z =
      total ds (fun d => total ds (fun e => total U (fun x => total U (F z d e x)))) := by
    unfold enddeg
    rw [total_prod ds ds]
    apply total_congr; intro d _
    apply total_congr; intro e _
    exact total_prod U U _ _
  simp only [E]
  rw [swap U ds]
  apply total_mono; intro d _
  rw [swap U ds]
  apply total_mono; intro e _
  rw [swap U U]
  apply total_mono; intro x _
  rw [swap U U]
  apply total_mono; intro w _
  exact common_end U hu d e x w

/-- Each index of the list is a separate ordered choice. Repeated numerical
displacements are intentionally retained. The next level concatenates a tuple
with a second tuple with its signs negated; all sign choices are fixed. -/
def signedTuples (D : List Int) : Nat → List Int
  | 0 => D
  | k+1 => let ds := signedTuples D k
           ds.flatMap (fun d => ds.map (fun e => d-e))

theorem dyadic_mass (U D : List Int) (hu : U.Nodup) (k : Nat) :
    let ds := signedTuples D k
    mass U ds * mass U ds ≤ U.length * mass U (signedTuples D (k+1)) := by
  dsimp only
  apply Nat.le_trans (cauchy U (enddeg U (signedTuples D k)))
  apply Nat.mul_le_mul_left
  rw [mass_eq]; simp only [signedTuples, total_flatMap, total_map]
  exact energy_doubling U _ hu

theorem overlap_le (U : List Int) (hu : U.Nodup) (d : Int) : overlap U d ≤ U.length := by
  have h := total_mono U (f := fun x => total U (hit d x)) (g := fun _ => 1) (by
    intro x _
    change total U (fun z => if z = x + d then 1 else 0) ≤ 1
    rw [point_total U hu]
    split <;> decide)
  simpa [overlap, total_const] using h

theorem total_pos {xs : List α} {f : α → Nat} :
    0 < total xs f ↔ ∃ x ∈ xs, 0 < f x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h : 0 < f a + total xs f ↔ 0 < f a ∨ 0 < total xs f := by omega
    rw [total_cons, h, ih]
    simp

theorem overlap_pos_iff (U : List Int) (d : Int) :
    0 < overlap U d ↔ ∃ x ∈ U, ∃ z ∈ U, d = z-x := by
  unfold overlap; simp only [total_pos]
  constructor
  · rintro ⟨x,hx,z,hz,h⟩
    refine ⟨x,hx,z,hz,?_⟩
    unfold hit at h; split at h <;> omega
  · rintro ⟨x,hx,z,hz,h⟩
    refine ⟨x,hx,z,hz,?_⟩
    have hz' : z=x+d := by omega
    simp [hit,hz']

/-- Number of ordered label tuples whose fixed signed sum belongs to U-U. -/
def goodCount (U D : List Int) (k : Nat) : Nat :=
  total (signedTuples D k) (fun d => if 0 < overlap U d then 1 else 0)

theorem mass_at_most_starts (U D : List Int) (k : Nat) (hu : U.Nodup) :
    mass U (signedTuples D k) ≤ U.length * goodCount U D k := by
  unfold goodCount; rw [mass_eq, ← total_mulL]
  apply total_mono; intro d _
  split
  · simpa using overlap_le U hu d
  · omega

/-- All scales are encoded exactly: a/b is a common lower bound for
each overlap relative to U. The starting-point mass survives doubling. -/
theorem mass_lower (U D : List Int) (hu : U.Nodup) (hpos : 0 < U.length)
    (a b : Nat) (hpop : ∀ d ∈ D, U.length*a ≤ b*overlap U d) (k : Nat) :
    U.length*(D.length*a)^(2^k) ≤ b^(2^k)*mass U (signedTuples D k) := by
  induction k with
  | zero =>
    simp only [Nat.pow_zero, Nat.pow_one, signedTuples, mass_eq]
    have h := total_mono D (f := fun _ => U.length*a) (g := fun d => b*overlap U d) hpop
    rw [total_const, total_mulL] at h
    simpa only [Nat.mul_left_comm, Nat.mul_assoc, Nat.mul_comm] using h
  | succ k ih =>
    let p := (D.length*a)^(2^k)
    let q := b^(2^k)
    let m := mass U (signedTuples D k)
    let m' := mass U (signedTuples D (k+1))
    have ih' : U.length*p ≤ q*m := ih
    have hE : m*m ≤ U.length*m' := dyadic_mass U D hu k
    have H : U.length * (U.length * (p*p)) ≤ U.length * ((q*q)*m') := calc
      _ = (U.length*p)*(U.length*p) := by ac_rfl
      _ ≤ (q*m)*(q*m) := Nat.mul_le_mul ih' ih'
      _ = (q*q)*(m*m) := by ac_rfl
      _ ≤ (q*q)*(U.length*m') := Nat.mul_le_mul_left _ hE
      _ = _ := by ac_rfl
    have HH := Nat.le_of_mul_le_mul_left H hpos
    simpa only [Nat.pow_succ 2 k, Nat.pow_mul, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] using HH

/-- Lemma 13.3 (integer, cross-multiplied form). For each power-of-two
length s = 2^k, at least (|D|a/b)^s ordered tuples have signed sum in U-U.
For b>0 this is exactly the density assertion. Positions of D are the labels,
so a displacement may occur repeatedly. The deterministic signs are specified
by signedTuples, starting with +, then replacing σ by (σ,-σ). -/
theorem signed_sum_count (U D : List Int) (hu : U.Nodup) (hpos : 0 < U.length)
    (a b : Nat) (hpop : ∀ d ∈ D, U.length*a ≤ b*overlap U d) (k : Nat) :
    (D.length*a)^(2^k) ≤ b^(2^k) * goodCount U D k := by
  apply Nat.le_of_mul_le_mul_left (c := U.length) _ hpos
  calc U.length*((D.length*a)^(2^k)) ≤ b^(2^k)*mass U (signedTuples D k) :=
        mass_lower U D hu hpos a b hpop k
    _ ≤ b^(2^k)*(U.length*goodCount U D k) :=
        Nat.mul_le_mul_left _ (mass_at_most_starts U D k hu)
    _ = _ := by ac_rfl

#print axioms signed_sum_count

end QiuSampling
