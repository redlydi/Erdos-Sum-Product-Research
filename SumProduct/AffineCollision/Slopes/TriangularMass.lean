import Std

/- Finite triangular decoding for the Fourier product bound.
   Lists retain multiplicity. A mark of type X represents a physical choice.
   For an additive target G, peel t x is t minus the vector of x. -/
namespace SlopesTriangularMass

variable {X G : Type} [DecidableEq G] (zero : G) (peel : G → X → G)

def ways : List (List X) → G → Nat
  | [], t => if t = zero then 1 else 0
  | row :: tail, t => (row.map (fun x => ways tail (peel t x))).sum

-- A witness for a nonempty completion, using the same ordered cells.
def possible : List (List X) → G → Prop
  | [], t => t = zero
  | row :: tail, t => ∃ x ∈ row, possible tail (peel t x)

theorem sumCap (row : List X) (f : X → Nat) (test : X → Bool) (C : Nat)
    (h : ∀ x ∈ row, f x ≤ if test x then C else 0) :
    (row.map f).sum ≤ row.countP test * C := by
  induction row with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    rw [List.map_cons, List.sum_cons, List.countP_cons, Nat.add_mul]
    cases he : test x <;> simp [he] at hx ⊢ <;> omega

theorem noWays (rows : List (List X)) (t : G)
    (h : ¬ possible zero peel rows t) : ways zero peel rows t = 0 := by
  induction rows generalizing t with
  | nil => simp [possible] at h; simp [ways, h]
  | cons row tail ih =>
    rw [ways]
    have b := sumCap row (fun x => ways zero peel tail (peel t x))
      (fun _ => false) 0 (by
        intro x hx
        have hn : ¬ possible zero peel tail (peel t x) :=
          fun hp => h (by rw [possible]; exact ⟨x, hx, hp⟩)
        simp [ih _ hn])
    simpa using b

-- Each stage has a reading whose value on later cells vanishes.
-- The two equations below express this directly in residual-target notation.
def triangular (B : Nat) : List (List X) → Prop
  | [] => True
  | row :: tail =>
    (∃ (read : G → Nat) (code : X → Nat),
      (∀ t x, read (peel t x) = read zero → read t = code x) ∧
      (∀ later ∈ tail, ∀ x ∈ later, ∀ t, read (peel t x) = read t) ∧
      (∀ q, row.countP (fun x => decide (code x = q)) ≤ B)) ∧
    triangular B tail

omit [DecidableEq G] in
theorem tailInvisible (rows : List (List X)) (read : G → Nat)
    (inv : ∀ row ∈ rows, ∀ x ∈ row, ∀ t, read (peel t x) = read t)
    (t : G) (h : possible zero peel rows t) : read t = read zero := by
  induction rows generalizing t with
  | nil => rw [possible] at h; rw [h]
  | cons row tail ih =>
    rw [possible] at h
    obtain ⟨x, hx, hp⟩ := h
    rw [← inv row (by simp) x hx t]
    exact ih (fun r hr => inv r (by simp [hr])) _ hp

theorem fiberCap (B : Nat) (rows : List (List X))
    (h : triangular zero peel B rows) (t : G) :
    ways zero peel rows t ≤ B ^ rows.length := by
  induction rows generalizing t with
  | nil => simp [ways]; split <;> simp
  | cons row tail ih =>
    rw [triangular] at h
    obtain ⟨⟨read, code, decode, inv, cap⟩, ht⟩ := h
    rw [ways, List.length_cons, Nat.pow_succ, Nat.mul_comm]
    refine Nat.le_trans (sumCap row _ (fun x => decide (code x = read t))
      (B ^ tail.length) ?_) (Nat.mul_le_mul_right _ (cap (read t)))
    intro x _
    by_cases hp : possible zero peel tail (peel t x)
    · have eq := decode t x (tailInvisible zero peel tail read inv _ hp)
      simpa only [← eq, decide_true, ↓reduceIte] using ih ht (peel t x)
    · rw [noWays zero peel tail _ hp]
      exact Nat.zero_le _

theorem collisionCap (B N : Nat) (rows : List (List X))
    (h : triangular zero peel B rows) (rightTotals : List G)
    (size : rightTotals.length ≤ N ^ rows.length) :
    (rightTotals.map (ways zero peel rows)).sum ≤ N ^ rows.length * B ^ rows.length := by
  have b := sumCap rightTotals (ways zero peel rows) (fun _ => true)
    (B ^ rows.length) (fun t _ => by simpa using fiberCap zero peel B rows h t)
  exact Nat.le_trans b (Nat.mul_le_mul_right _ (by simpa using size))

#print axioms fiberCap
#print axioms collisionCap
end SlopesTriangularMass
