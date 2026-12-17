import QiuESReal
import QiuWalkScales

/-! Precisely where the present formalization stops. `WalkExtraction` is
NOT asserted, and is NOT synonymous with Estimates I and II: deducing it
requires constructing the common partition, kernels, filtered walks and
verifying every field and scale bound. The implication proved below directly
composes the finite path mathematics with the exact real-exponent conclusion. -/
namespace QiuBridge
open QiuWalk QiuES Filter

/-- The window prescribed by (4.1). -/
def window (α β : ℝ) (k : ℕ) (lam : ℝ) : Prop :=
  2 < (k:ℝ)*(α+β) ∧ 0 < lam ∧ lam < min α (min β 1)/(1000*(k+1:ℝ))

/-- Missing, independent construction obligation, stated with the actual
sumset AND product-set deficits and no asymptotic conclusion in its type. -/
def WalkExtraction : Prop :=
  ∀ α β : ℝ, 0 < α → α < 1 → 0 < β → β < 1 → ∀ k : ℕ, ∀ lam : ℝ, window α β k lam →
  ∃ N : ℕ, ∀ A : Finset ℕ, A.Nonempty → (∀ a ∈ A, 0 < a) → N ≤ A.card →
    ((sumset A).card:ℝ) ≤ (A.card:ℝ)^(2-α) → ((prodset A).card:ℝ) ≤ (A.card:ℝ)^(2-β) →
    ∃ (s : RoundData) (μ : ℝ), Admissible s ∧ s.rounds = k ∧ s.vertices.length ≤ A.card ∧
      (s.transCap:ℝ)/s.denominator ≤ (A.card:ℝ)^(-α-μ+3*lam) ∧
      (tot s.multipliers s.weight:ℝ)/s.denominator ≤ (A.card:ℝ)^(μ-β+3*lam) ∧
      (s.rowBudget:ℝ) ≤ 2*lam*s.vertices.length*s.denominator ∧
      (s.pruneBudget:ℝ) ≤ (A.card:ℝ)^(-β+3*lam)*s.vertices.length*s.denominator

theorem exists_window {α β : ℝ} (ha : 0<α) (hb : 0<β) :
    ∃ (k : ℕ) (lam : ℝ), window α β k lam := by
  obtain ⟨k,hk⟩ := exists_nat_gt (2/(α+β))
  have hsum : 0 < α+β := by linarith
  have hm : 0 < min α (min β 1) := lt_min ha (lt_min hb (by norm_num))
  have hd : (0:ℝ) < 1000*(k+1:ℝ) := by positivity
  let u := min α (min β 1)/(1000*(k+1:ℝ))
  have hu : 0<u := div_pos hm hd
  exact ⟨k,u/2,(div_lt_iff₀ hsum).mp hk,by positivity,by change u/2 < u; linarith⟩

/-- Assuming precisely the missing extraction, the two growth deficits cannot
hold together for large sets. Parameter selection and all real thresholds are proved. -/
theorem no_joint_from_extraction (h : WalkExtraction) : NoJointDeficit := by
  intro α β ha ha1 hb hb1
  obtain ⟨k,lam,hw⟩ := exists_window ha hb
  obtain ⟨N,hN⟩ := h α β ha ha1 hb hb1 k lam hw
  obtain ⟨hk,hl,hupper⟩ := hw
  have hden : 0 < 1000*(k+1:ℝ) := by positivity
  have hmin := (lt_div_iff₀ hden).mp hupper
  have bound := hmin.trans_le ((min_le_right _ _).trans (min_le_right _ _))
  have betab := hmin.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have hkl : 0 ≤ (k:ℝ)*lam := by positivity
  have hsmall : 4*(k:ℝ)*lam < 1/2 := by nlinarith
  have hforb : 3*lam < β := by nlinarith
  have hdecay : 1 < (k:ℝ)*(α+β-6*lam) := by nlinarith
  obtain ⟨B,hB⟩ := Filter.eventually_atTop.mp (eventually_no_walk k hsmall hforb hdecay)
  obtain ⟨n,hn⟩ := exists_nat_gt B
  refine ⟨max N n,?_⟩; intro A hne hp hcard ⟨hs,ht⟩
  obtain ⟨s,μ,adm,hr,hv,hp',hw',hf,hg⟩ := hN A hne hp ((le_max_left ..).trans hcard) hs ht
  have hbn : n ≤ A.card := (le_max_right ..).trans hcard
  have hbr : B ≤ (A.card:ℝ) := hn.le.trans (by exact_mod_cast hbn)
  exact hB _ hbr s adm hr (by exact_mod_cast hv) μ hp' hw' hf hg

/-- Conditional only; no instance of `WalkExtraction` has been established. -/
theorem es_from_walk_extraction (h : WalkExtraction) : ESch :=
  global_from_no_joint (no_joint_from_extraction h)

#print axioms exists_window
#print axioms no_joint_from_extraction
#print axioms es_from_walk_extraction
end QiuBridge
