import Std
/-! Final quantifier conversion, independent of the currently unformalized
arithmetic estimates. This file does not establish their hypothesis. -/
namespace SumProduct
def unique : List Nat → List Nat
  | [] => []
  | x :: xs => if x ∈ unique xs then unique xs else x :: unique xs

theorem mem_unique (x : Nat) (xs : List Nat) : x ∈ unique xs ↔ x ∈ xs := by
  induction xs generalizing x with
  | nil => simp [unique]
  | cons a xs ih =>
    simp only [unique]
    split <;> rename_i h
    · have ha : a ∈ xs := (ih a).mp h
      rw [ih x]
      simp only [List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | h')
        · exact ha
        · exact h'
    · simp only [List.mem_cons, ih]

theorem unique_nodup (xs : List Nat) : (unique xs).Nodup := by
  induction xs with
  | nil => simp [unique]
  | cons a xs ih =>
    simp only [unique]
    split
    · exact ih
    · exact List.nodup_cons.mpr ⟨by assumption, ih⟩

-- The count is a count of distinct outputs, not the number of ordered pairs.
def sumset (A : List Nat) := unique (A.flatMap fun a => A.map fun b => a+b)
def prodset (A : List Nat) := unique (A.flatMap fun a => A.map fun b => a*b)
def growth (A : List Nat) := max (sumset A).length (prodset A).length

theorem sumset_spec (A : List Nat) (s : Nat) : s ∈ sumset A ↔ ∃ a ∈ A, ∃ b ∈ A, a+b=s := by
  simp [sumset, mem_unique, List.mem_flatMap, List.mem_map]

theorem prodset_spec (A : List Nat) (s : Nat) : s ∈ prodset A ↔ ∃ a ∈ A, ∃ b ∈ A, a*b=s := by
  simp [prodset, mem_unique, List.mem_flatMap, List.mem_map]

theorem sumset_nodup (A : List Nat) : (sumset A).Nodup := unique_nodup _
theorem prodset_nodup (A : List Nat) : (prodset A).Nodup := unique_nodup _

theorem growth_pos {A : List Nat} (h : A ≠ []) : 0 < growth A := by
  cases A with
  | nil => contradiction
  | cons a xs =>
    have hm : a+a ∈ sumset (a::xs) := by
      unfold sumset
      rw [mem_unique]
      exact List.mem_flatMap.mpr ⟨a, by simp, List.mem_map.mpr ⟨a, by simp, rfl⟩⟩
    have hh := List.length_pos_of_mem hm
    unfold growth
    omega

/-- Natural-power version of the final small-cardinality adjustment.
The hypothesis is the large-set estimate, *not proved here*. -/
theorem uniform_from_large
    (k N : Nat)
    (large : ∀ A : List Nat, A.Nodup → A ≠ [] →
      (∀ a ∈ A, 0 < a) → N ≤ A.length →
      A.length ^ (2*k-1) ≤ (growth A)^k) :
    ∃ C : Nat, 0 < C ∧ ∀ A : List Nat, A.Nodup → A ≠ [] →
      (∀ a ∈ A, 0 < a) →
      A.length ^ (2*k-1) ≤ C * (growth A)^k := by
  let C := (N+1)^(2*k-1)
  have hc : 0 < C := Nat.pow_pos (by omega)
  refine ⟨C,hc,?_⟩
  intro A hnd hnon hpos
  by_cases h : N ≤ A.length
  · exact Nat.le_trans (large A hnd hnon hpos h) (Nat.le_mul_of_pos_left _ hc)
  · have hn : A.length ≤ N+1 := by omega
    exact Nat.le_trans (Nat.pow_le_pow_left hn _) (Nat.le_mul_of_pos_right _ (Nat.pow_pos (growth_pos hnon)))

#print axioms mem_unique
#print axioms unique_nodup
#print axioms sumset_spec
#print axioms prodset_spec
#print axioms sumset_nodup
#print axioms prodset_nodup
#print axioms growth_pos
#print axioms uniform_from_large
end SumProduct
