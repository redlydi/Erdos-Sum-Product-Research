import Mathlib.Tactic
/-! The finite adaptive transfer step §12.4 of Qiu's sampling theorem.
An atom is a full realization of the public variables, and a test at a
selected row is allowed to depend on its exposed history. No independence of
the failure events is assumed. The construction of widths, entropy budget,
and the existence of a short informative path are not asserted here. -/
namespace QiuTestTransfer
open Finset
open scoped BigOperators

variable {W H I : Type*} [DecidableEq W] [DecidableEq H]
noncomputable def mass (w : W → ℝ) (s : Finset W) := ∑ x ∈ s, w x

/-- Prefix events are unions of entire current-history fibers. Rare-hit
bounds are given *only on the individual history fibers*, not conditionally
on the entire intersection of selected rare-hit events. -/
theorem one_conditioning (Ω prev hit : Finset W) (w : W → ℝ) (hist : W → H) (c : ℝ)
    (hprev : prev ⊆ Ω)
    (hvisible : ∀ x ∈ prev, ∀ y ∈ Ω, hist y = hist x → y ∈ prev)
    (hrare : ∀ u ∈ Ω.image hist,
      mass w ((Ω.filter (fun x => hist x=u)) ∩ hit) ≤ c*mass w (Ω.filter (fun x => hist x=u))) :
    mass w (prev ∩ hit) ≤ c*mass w prev := by
  classical
  let V := prev.image hist
  have node (u) (hu : u ∈ V) :
      prev.filter (fun x => hist x=u) = Ω.filter (fun x => hist x=u) := by
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hu
    ext y
    simp only [mem_filter]
    constructor
    · rintro ⟨hy,he⟩; exact ⟨hprev hy,he⟩
    · rintro ⟨hy,he⟩; exact ⟨hvisible x hx y hy he,he⟩
  have sub (u) (hu : u ∈ V) :
      (prev ∩ hit).filter (fun x => hist x=u) =
      (Ω.filter (fun x => hist x=u)) ∩ hit := by
    rw [← node u hu]; ext y; simp [and_assoc,and_left_comm,and_comm]
  have hmap : ∀ x ∈ prev ∩ hit, hist x ∈ V := by
    intro x hx; exact mem_image_of_mem _ (mem_inter.mp hx).1
  unfold mass
  rw [← sum_fiberwise_of_maps_to hmap w]
  rw [← sum_fiberwise_of_maps_to (s:=prev) (t:=V) (g:=hist) (fun _ hx => mem_image_of_mem _ hx) w,
    mul_sum]
  apply sum_le_sum; intro u hu
  rw [sub u hu, node u hu]
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hu
  exact hrare _ (mem_image_of_mem _ (hprev hx))

/-- The selected indices are already enumerated in chronological order.
A missing row is encoded by exclusion from its hit event. -/
def prefixHits (Ω : Finset W) (hit : ℕ → Finset W) : ℕ → Finset W
  | 0 => Ω
  | k+1 => prefixHits Ω hit k ∩ hit k

theorem prefix_sub (Ω : Finset W) (hit : ℕ → Finset W) (k : ℕ) :
    prefixHits Ω hit k ⊆ Ω := by
  induction k with
  | zero => rfl
  | succ k ih => exact fun _ hx => ih (mem_inter.mp hx).1

theorem adaptive_transfer (Ω : Finset W) (w : W → ℝ) (hist : ℕ → W → H)
    (hit : ℕ → Finset W) (c : ℝ) (hc : 0 ≤ c) (k : ℕ)
    (hvisible : ∀ j < k, ∀ x ∈ prefixHits Ω hit j, ∀ y ∈ Ω,
      hist j y = hist j x → y ∈ prefixHits Ω hit j)
    (hrare : ∀ j < k, ∀ u ∈ Ω.image (hist j),
      mass w ((Ω.filter (fun x => hist j x=u)) ∩ hit j) ≤
        c*mass w (Ω.filter (fun x => hist j x=u))) :
    mass w (prefixHits Ω hit k) ≤ c^k * mass w Ω := by
  induction k with
  | zero => simp [prefixHits]
  | succ k ih =>
    have hh := one_conditioning Ω (prefixHits Ω hit k) (hit k) w (hist k) c
      (prefix_sub Ω hit k) (hvisible k (by omega)) (hrare k (by omega))
    have h := ih (fun j hj => hvisible j (by omega)) (fun j hj => hrare j (by omega))
    calc _ ≤ c * mass w (prefixHits Ω hit k) := hh
         _ ≤ c * (c^k * mass w Ω) := mul_le_mul_of_nonneg_left h hc
         _ = _ := by ring

/-- The deterministic realization satisfies every prescribed test at once
whenever the sum of the failure bounds is strictly less than total mass. -/
theorem fix_public_randomness (Ω : Finset W) (rules : Finset I)
    (w : W → ℝ) (bad : I → Finset W) (hweight : ∀ x ∈ Ω, 0 ≤ w x)
    (hsub : ∀ i ∈ rules, bad i ⊆ Ω)
    (ε : I → ℝ) (hbound : ∀ i ∈ rules, mass w (bad i) ≤ ε i)
    (hgap : ∑ i ∈ rules, ε i < mass w Ω) : ∃ x ∈ Ω, ∀ i ∈ rules, x ∉ bad i := by
  classical
  by_contra! h
  have hcov (x) (hx : x ∈ Ω) :
      w x ≤ ∑ i ∈ rules, (if x ∈ bad i then w x else 0) := by
    obtain ⟨i,hi,hx'⟩ := h x hx
    have hh := single_le_sum (f:=fun i => if x ∈ bad i then w x else 0)
      (fun j _ => by dsimp only; split <;> simp [hweight x hx]) hi
    simpa [hx'] using hh
  have hT := sum_le_sum hcov
  rw [sum_comm] at hT
  have hnode (i) (hi : i ∈ rules) : ∑ x ∈ Ω, (if x ∈ bad i then w x else 0) = mass w (bad i) := by
    rw [← sum_filter]
    have he : Ω.filter (fun x => x ∈ bad i) = bad i := by
      ext x; simp only [mem_filter]; exact and_iff_right_of_imp (fun hx => hsub i hi hx)
    rw [he]; rfl
  have hT' : mass w Ω ≤ ∑ i ∈ rules, ε i := hT.trans
    (sum_le_sum (fun i hi => (hnode i hi).le.trans (hbound i hi)))
  linarith

#print axioms one_conditioning
#print axioms adaptive_transfer
#print axioms fix_public_randomness
end QiuTestTransfer

