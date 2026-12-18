import V9

/-! Arithmetic residue-fiber cap for the AC spectral Slopes argument.

No arithmetic estimate for complete affine collisions is imported or used.
The native Qiu table supplies the simultaneous-prefix rule and tests; its
native sparse signed-sum machinery is used only inside a single reading
fiber. The lower bound is for true planar zero sums on the same labels. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Congruence

noncomputable section

def planarSigned (Δ : ℚ → Plane) (k : ℕ) (u : Word k) : Plane :=
  (signed (fun z => (Δ z).1) k u, signed (fun z => (Δ z).2) k u)

@[simp] theorem planarSigned_zero (Δ : ℚ → Plane) (u : Word 0) :
    planarSigned Δ 0 u = Δ u := rfl

@[simp] theorem planarSigned_succ (Δ : ℚ → Plane) (k : ℕ) (u v : Word k) :
    planarSigned Δ (k+1) (u,v) = planarSigned Δ k u - planarSigned Δ k v := rfl

def planarZero (Δ : ℚ → Plane) (U : Finset ℚ) (k : ℕ) : Finset (Word k) :=
  (tuples U k).filter (fun w => planarSigned Δ k w = 0)

def LowerPlanarMoment (Δ : ℚ → Plane) (E : Finset ℚ) (n k J : ℕ) (η : ℝ) : Prop :=
  ∀ U ⊆ E, ((U.card : ℝ) * (n:ℝ)^(-η))^(2^(k+1)) ≤
    (n:ℝ)^J * ((planarZero Δ U (k+1)).card : ℝ)

theorem planarZero_le_opposite (Δ : ℚ → Plane) (U : Finset ℚ)
    (k : ℕ) (s : Bool) :
    (planarZero Δ U k).card ≤ (sums U (witness Δ (!s)) k 0).card := by
  apply card_le_card
  intro w hw
  obtain ⟨hm,he⟩ := mem_filter.mp hw
  refine mem_filter.mpr ⟨hm,?_⟩
  cases s
  · exact congrArg Prod.fst he
  · exact congrArg Prod.snd he

theorem serial_record {H : Table} {Δ : ℚ → Plane} {F U : Finset ℚ}
    {d t j : ℕ} {C c : ℝ} {e : ℚ} {I : Finset ℕ}
    (hv : H.Valid Δ F d t C c) (hj : j < d) (hI : I ⊆ H.block j)
    (hfit : ∀ i ∈ F, Fit Δ i) (hp : Positive F)
    (he : e ∈ F) (hUF : U ⊆ F)
    (hserial : ∀ i ∈ U, H.serial Δ j i = H.serial Δ j e) :
    Record H.row I C e U := by
  intro i hi l hl
  have hs := Prod.mk.inj (hserial i hi)
  have heq : ∀ l ∈ H.block j, H.entry l i = H.entry l e := by
    intro l hl
    exact equal_entry (hp i (hUF hi)) (hfit i (hUF hi)) (hp e he) (hfit e he)
      ((code_eq hs.2).2 l hl)
  exact ⟨hv.residual j hj i (hUF hi) e he hs.1 heq l (hI hl), heq l (hI hl)⟩

/-- An arithmetic table record is the actual full block of valuations and
the starting key, not separate arbitrary rows at each tested prime. -/
theorem signed_sparse_of_serial_fiber {H : Table} {Δ : ℚ → Plane}
    {F U Z : Finset ℚ} {d j n k J : ℕ} {a B β C c θ : ℝ} {e : ℚ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 0 < (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (he : e ∈ F) (hUF : U ⊆ F)
    (hj : j < d) (I : Finset ℕ) (hI : I ⊆ H.block j) (hq : H.q ≤ I.card)
    (s : Bool) (u : ℕ → ℤ) (z : Plane ⧸ ker H.row I s u)
    (hserial : ∀ i ∈ U, H.serial Δ j i = H.serial Δ j e)
    (hlow : ∀ i ∈ U, Low Δ H.row I s u i)
    (hsame : ∀ i ∈ U, QuotientAddGroup.mk (Δ i) = z) :
    Sparse U (witness Δ (!s)) n k a θ := by
  apply sparse_of_fiber hcount hz hpZ hZ hn
  intro hU
  have hrec : Record H.row I C e U :=
    serial_record hv hj hI hfit (fun i hi => (hmul i hi).1) he hUF hserial
  apply has_fiber hmul hfit hU hUF he hrec hlow _
    ((Nat.cast_le.mpr (card_le_card hI)).trans (hb.few j hj)) (hv.tests j hj I hI hq)
  intro i hi b hb'
  exact QuotientAddGroup.eq_iff_sub_mem.mp ((hsame i hi).trans (hsame b hb').symm)

/-- Pure exponent comparison with the actual Qiu power-of-two word format.
The desired global cap exponent does not have to equal the sampling
parameter a. In particular a=.009 and cap=.1 are admissible. -/
theorem card_cap_of_sparse_moment {Δ : ℚ → Plane} {U : Finset ℚ}
    {n k J : ℕ} {a θ η cap : ℝ} {s : Bool}
    (hn : 1 ≤ (n:ℝ))
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hS : Sparse U (witness Δ (!s)) n k a θ)
    (hM : LowerPlanarMoment Δ U n k J η) :
    (U.card:ℝ) ≤ (n:ℝ)^cap := by
  have hd : 0 < (n:ℝ) := lt_of_lt_of_le zero_lt_one hn
  by_cases hu : U.Nonempty
  · have hcard : (0:ℝ) < U.card := Nat.cast_pos.mpr hu.card_pos
    apply sparse_ineq (J := J) (m := k) (η := η)
      (b := 2*(2:ℝ)^(k+1)*θ+a/2) hcard hn hgap
    exact (hM U Subset.rfl).trans (mul_le_mul_of_nonneg_left
      ((Nat.cast_le.mpr (planarZero_le_opposite Δ U (k+1) s)).trans (hS 0))
      (pow_nonneg hd.le _))
  · simp [not_nonempty_iff_eq_empty.mp hu, (Real.rpow_nonneg hd.le cap)]


/-- The selected spectral cell may be a proper subset of the full serial
cell (e.g. because we remember its complete earlier key history). -/
theorem serial_reading_fiber_cap {H : Table} {Δ : ℚ → Plane}
    {F U Z : Finset ℚ} {d j n k J : ℕ} {a B β C c θ η cap : ℝ} {e : ℚ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 1 ≤ (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (he : e ∈ F) (hUF : U ⊆ F)
    (hj : j < d) (I : Finset ℕ) (hI : I ⊆ H.block j) (hq : H.q ≤ I.card)
    (s : Bool) (u : ℕ → ℤ) (z : Plane ⧸ ker H.row I s u)
    (hserial : ∀ i ∈ U, H.serial Δ j i = H.serial Δ j e)
    (hlow : ∀ i ∈ U, Low Δ H.row I s u i)
    (hsame : ∀ i ∈ U, QuotientAddGroup.mk (Δ i) = z)
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hM : LowerPlanarMoment Δ F n k J η) :
    (U.card:ℝ) ≤ (n:ℝ)^cap :=
  card_cap_of_sparse_moment hn hgap
    (signed_sparse_of_serial_fiber hv hb hcount (lt_of_lt_of_le zero_lt_one hn)
      hz hpZ hZ hmul hfit he hUF hj I hI hq s u z hserial hlow hsame)
    (fun V hV => hM V (hV.trans hUF))

/-- Concrete quotient fiber of an exact full-block serial cell. -/
def exactQuotientFiber (H : Table) (Δ : ℚ → Plane) (F : Finset ℚ) (j : ℕ)
    (v : ℕ × Finset Token) (I : Finset ℕ) (s : Bool) (u : ℕ → ℤ)
    (z : Plane ⧸ ker H.row I s u) : Finset ℚ :=
  (F.filter fun i => H.serial Δ j i = v).filter fun i =>
    Low Δ H.row I s u i ∧ QuotientAddGroup.mk (Δ i) = z

theorem exactQuotientFiber_cap {H : Table} {Δ : ℚ → Plane}
    {F Z : Finset ℚ} {d j n k J : ℕ} {a B β C c θ η cap : ℝ} {e : ℚ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 1 ≤ (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (he : e ∈ F)
    (hj : j < d) (I : Finset ℕ) (hI : I ⊆ H.block j) (hq : H.q ≤ I.card)
    (s : Bool) (u : ℕ → ℤ) (z : Plane ⧸ ker H.row I s u)
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hM : LowerPlanarMoment Δ F n k J η) :
    ((exactQuotientFiber H Δ F j (H.serial Δ j e) I s u z).card:ℝ) ≤ (n:ℝ)^cap := by
  let U := exactQuotientFiber H Δ F j (H.serial Δ j e) I s u z
  have hUF : U ⊆ F := (filter_subset _ _).trans (filter_subset _ _)
  have hS : Sparse U (witness Δ (!s)) n k a θ :=
    signed_sparse_of_serial_fiber hv hb hcount (lt_of_lt_of_le zero_lt_one hn)
      hz hpZ hZ hmul hfit he hUF hj I hI hq s u z
      (fun i hi => (mem_filter.mp (mem_filter.mp hi).1).2)
      (fun i hi => (mem_filter.mp hi).2.1)
      (fun i hi => (mem_filter.mp hi).2.2)
  exact card_cap_of_sparse_moment hn hgap hS (fun V hV => hM V (hV.trans hUF))

end

#print axioms signed_sparse_of_serial_fiber
#print axioms serial_reading_fiber_cap
#print axioms exactQuotientFiber_cap
end AffineCollision.NativeSlopes

