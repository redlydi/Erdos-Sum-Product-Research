import ACDependencyGuard
import ACPublicMaxEndpoint

/-! Check literal endpoints; both sources of arithmetic information remain
genuine premises. No unconditional integer theorem is declared here. -/
#dot3_guard_theorem Dot3AC.affineCollision_of_common_uniform_moments :
  (∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧
    Dot3AC.SlopesUniformEventually m ∧ Dot3AC.ShiftsUniformEventually B m) →
  (∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧ Dot3AC.FixedMomentAC B m)

#dot3_guard_theorem Dot3AC.affineCollision_of_unbounded_slopes_and_native :
  (∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧ Dot3AC.SlopesUniformEventually m) →
  (∀ B m : ℕ, 1 ≤ B → 1 ≤ m →
    Dot3AC.PhysicalShifts.Monomialization.NativeOneBlock (B+2) (8*(B+2)*m+2) (1/100000) 1) →
  Dot3AC.AffineCollision

#dot3_guard_theorem Dot3AC.PublicMax.positiveIntegerMax_of_affineCollision :
  Dot3AC.AffineCollision →
    ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℕ, A.Nonempty →
      (∀ a ∈ A, 0 < a) →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max (((A ×ˢ A).image (fun p : ℕ × ℕ => p.1 + p.2)).card : ℝ)
            (((A ×ˢ A).image (fun p : ℕ × ℕ => p.1 * p.2)).card : ℝ)

#dot3_guard_theorem Dot3AC.PublicMax.positiveSignedMax_of_affineCollision :
  Dot3AC.AffineCollision →
    ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℤ, A.Nonempty →
      (∀ a ∈ A, 0 < a) →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max (((A ×ˢ A).image (fun p : ℤ × ℤ => p.1 + p.2)).card : ℝ)
            (((A ×ˢ A).image (fun p : ℤ × ℤ => p.1 * p.2)).card : ℝ)

