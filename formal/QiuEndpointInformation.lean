import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Tactic
/-! Qiu §7.1: information cost of an endpoint sampled uniformly from a
large overlap. Statements in nats. The finite ambient pool may itself be
a Cartesian product; no independence or coordinate assumptions are needed.
-/
noncomputable section
namespace QiuEndpoint
open Finset Real
local notation "F" => Real.negMulLog

theorem entropy_cap {α : Type*} (Z : Finset α) (hZ : Z.Nonempty) (p : α → ℝ)
    (hp : ∀ i ∈ Z, 0≤p i) (hprob : ∑ i ∈ Z, p i=1) :
    (∑ i ∈ Z, F (p i)) ≤ log (Z.card : ℝ) := by
  let n : ℝ := Z.card
  have hn : 0<n := by dsimp [n]; exact_mod_cast hZ.card_pos
  have h1 : (∑ _i ∈ Z, n⁻¹)=1 := by simp [n, Nat.ne_of_gt hZ.card_pos]
  have hJ := Real.concaveOn_negMulLog.le_map_sum
    (fun i (_ : i ∈ Z) => inv_nonneg.mpr hn.le) h1 (fun i hi => hp i hi)
  simp only [smul_eq_mul, ← mul_sum, hprob, mul_one] at hJ
  calc
    _ = n*(n⁻¹*(∑ i ∈ Z, F (p i))) := by field_simp
    _ ≤ n*F n⁻¹ := mul_le_mul_of_nonneg_left hJ hn.le
    _ = log (Z.card : ℝ) := by
      change n * (-(n⁻¹) * log n⁻¹) = log n
      rw [Real.log_inv]
      field_simp

def uniformRow {α : Type*} [DecidableEq α] (T : Finset α) (x : α) : ℝ :=
  if x∈T then (T.card : ℝ)⁻¹ else 0

private theorem row_total {α : Type*} [DecidableEq α] (Z T : Finset α)
    (hT : T.Nonempty) (hs : T ⊆ Z) : (∑ x ∈ Z, uniformRow T x)=1 := by
  rw [← sum_subset hs (fun i _ hi => by simp [uniformRow,hi])]
  simp [uniformRow, Nat.ne_of_gt hT.card_pos]

private theorem uniform_entropy {α : Type*} [DecidableEq α] (Z T : Finset α)
    (hT : T.Nonempty) (hs : T ⊆ Z) :
    (∑ x ∈ Z, F (uniformRow T x))= log (T.card:ℝ) := by
  rw [← sum_subset hs (fun i _ hi => by simp [uniformRow,hi])]
  have hh : ∀ i ∈ T, F (uniformRow T i) = F (T.card :ℝ)⁻¹ := fun i hi => by
    simp [uniformRow,hi]
  rw [sum_congr rfl hh]
  simp [Real.negMulLog_def,Real.log_inv,Nat.ne_of_gt hT.card_pos,←mul_assoc]

/-- For marginal X obtained by mixing uniform rows T(g) of the common
pool Z, I(g;X)=H(X)−H(X|g) is bounded by the largest log-cardinality
loss. In Qiu (7.3), the ambient pool is Z^t, the rows are products of
allowed endpoint sets, and the loss is at most t θ L. -/
theorem uniform_overlap_information {α β : Type*} [DecidableEq β]
    (G : Finset α) (Z : Finset β) (hZ : Z.Nonempty) (T : α → Finset β)
    (p : α → ℝ) (hp : ∀ g∈G, 0≤p g) (hprob : ∑ g ∈ G, p g=1)
    (hT : ∀ g∈G, (T g).Nonempty) (hs : ∀ g∈G, T g ⊆ Z)
    (L : ℝ) (hL : ∀ g∈G, L ≤ log ((T g).card:ℝ)) :
    (∑ x ∈ Z, F (∑ g ∈ G, p g * uniformRow (T g) x)) -
      (∑ g ∈ G, p g * ∑ x ∈ Z, F (uniformRow (T g) x)) ≤ log (Z.card:ℝ) - L := by
  have mnon (x) : 0 ≤ ∑ g ∈ G, p g * uniformRow (T g) x := by
    apply sum_nonneg; intro g hg
    apply mul_nonneg (hp g hg)
    unfold uniformRow
    split <;> positivity
  have mtotal : (∑ x ∈ Z, ∑ g ∈ G, p g * uniformRow (T g) x)=1 := by
    rw [sum_comm]
    apply Eq.trans _ hprob
    apply sum_congr rfl
    intro g hg
    rw [← mul_sum, row_total Z (T g) (hT g hg) (hs g hg), mul_one]
  have hupper := entropy_cap Z hZ _ (fun x _ => mnon x) mtotal
  have hlower : L ≤ ∑ g ∈ G, p g * ∑ x ∈ Z, F (uniformRow (T g) x) := by
    calc
      _ = ∑ g ∈ G, p g * L := by rw [← sum_mul, hprob, one_mul]
      _ ≤ _ := by
        apply sum_le_sum; intro g hg
        rw [uniform_entropy Z (T g) (hT g hg) (hs g hg)]
        exact mul_le_mul_of_nonneg_left (hL g hg) (hp g hg)
  linarith

end QiuEndpoint
#print axioms QiuEndpoint.entropy_cap
#print axioms QiuEndpoint.uniform_overlap_information
