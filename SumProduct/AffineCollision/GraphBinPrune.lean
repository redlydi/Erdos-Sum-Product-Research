import SumProduct.AffineCollision.UniformGraphWalk
import SumProduct.Reduction.RationalWalkConstraints
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic

/-! Selection of one real partner bin and a single pass removing whole
low-degree first-coordinate rows. No unproved regularity structural step
is needed at this finite stage. -/
namespace AffineCollision.GraphBinPrune
open scoped BigOperators

abbrev Edge := ℚ × ℚ

def binEdges (E : Finset Edge) (D : Finset ℚ) : Finset Edge :=
  E.filter (fun e => e.2 ∈ D)

def row (E : Finset Edge) (x : ℚ) : Finset Edge :=
  E.filter (fun e => e.1 = x)

def trim (E : Finset Edge) (d : ℕ) : Finset Edge :=
  E.filter (fun e => d ≤ (row E e.1).card)

def vertices (F : Finset Edge) : Finset ℚ := F.image Prod.fst

theorem select_bin (E : Finset Edge) {t : ℕ} (ht : 0 < t)
    (D : Fin t → Finset ℚ) (hc : ∀ e ∈ E, ∃ i, e.2 ∈ D i) :
    ∃ i, E.card ≤ t * (binEdges E (D i)).card := by
  let f (i : Fin t) := binEdges E (D i)
  have he : (Finset.univ : Finset (Fin t)).Nonempty := ⟨⟨0,ht⟩,Finset.mem_univ _⟩
  obtain ⟨i,_,hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin t))
    (fun j => (f j).card) he
  have hs : E ⊆ Finset.univ.biUnion f := by
    intro e he
    obtain ⟨j,hj⟩ := hc e he
    exact Finset.mem_biUnion.mpr ⟨j,Finset.mem_univ _,Finset.mem_filter.mpr ⟨he,hj⟩⟩
  refine ⟨i,(Finset.card_le_card hs).trans ?_⟩
  simpa only [Finset.card_univ,Fintype.card_fin] using
    Finset.card_biUnion_le_card_mul Finset.univ f (f i).card hmax

theorem trim_exact_row (E : Finset Edge) (d : ℕ) (x : ℚ) (hx : x ∈ vertices (trim E d)) :
    row (trim E d) x = row E x ∧ d ≤ (row (trim E d) x).card := by
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hx
  have hm := (Finset.mem_filter.mp he).2
  have hr : row (trim E d) e.1 = row E e.1 := by
    ext a
    constructor
    · intro ha
      obtain ⟨ha',heq⟩ := Finset.mem_filter.mp ha
      exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp ha').1,heq⟩
    · intro ha
      obtain ⟨ha',heq⟩ := Finset.mem_filter.mp ha
      exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨ha',heq.symm ▸ hm⟩,heq⟩
  exact ⟨hr,by rwa [hr]⟩

theorem trim_card_loss (A : Finset ℚ) (E : Finset Edge) (d : ℕ)
    (hEA : ∀ e ∈ E, e.1 ∈ A) :
    E.card ≤ (trim E d).card + A.card*d := by
  let low := E.filter (fun e => ¬ d ≤ (row E e.1).card)
  have hs : low ⊆ A.biUnion (fun x => if (row E x).card < d then row E x else ∅) := by
    intro e he
    obtain ⟨heE,heD⟩ := Finset.mem_filter.mp he
    refine Finset.mem_biUnion.mpr ⟨e.1,hEA e heE,?_⟩
    rw [ite_eq_left (Nat.lt_of_not_ge heD)]
    exact Finset.mem_filter.mpr ⟨heE,rfl⟩
  have hl := (Finset.card_le_card hs).trans
    (Finset.card_biUnion_le_card_mul A
      (fun x => if (row E x).card < d then row E x else ∅) d (by
        intro x _
        by_cases h : (row E x).card < d
        · simpa only [ite_eq_left h] using h.le
        · simp [h]))
  have he : (trim E d).card + low.card = E.card :=
    Finset.card_filter_add_card_filter_not (s:=E) (fun e => d ≤ (row E e.1).card)
  omega

def owner (F : Finset Edge) (e : ↥F) : ↥(vertices F) :=
  ⟨e.val.1,Finset.mem_image_of_mem Prod.fst e.property⟩

def mate {F : Finset Edge} (e : ↥F) : ℚ := e.val.2

theorem edge_inj (F : Finset Edge) :
    Function.Injective (fun e : ↥F => (owner F e,mate e)) := by
  intro e f h
  obtain ⟨ho,hm⟩ := Prod.mk.inj h
  exact Subtype.ext (Prod.ext (congrArg Subtype.val ho) hm)

theorem physical_degree (F : Finset Edge) (x : ↥(vertices F)) :
    UniformGraphWalk.degree (owner F) x = (row F x.val).card := by
  unfold UniformGraphWalk.degree UniformGraphWalk.fiber
  refine Finset.card_bij (fun (e : ↥F) _ => e.val) ?_ ?_ ?_
  · intro e he
    exact Finset.mem_filter.mpr ⟨e.property,congrArg Subtype.val (Finset.mem_filter.mp he).2⟩
  · intro e _ f _ he
    exact Subtype.ext he
  · intro e he
    obtain ⟨hF,hx⟩ := Finset.mem_filter.mp he
    exact ⟨⟨e,hF⟩,Finset.mem_filter.mpr ⟨Finset.mem_univ _,Subtype.ext hx⟩,rfl⟩

/-- All data required by the retained-bin walk come from a single
literal subset of the input edges. Retention and min degree are exact. -/
theorem prepare (A : Finset ℚ) (E : Finset Edge) {t : ℕ} (ht : 0 < t)
    (D : Fin t → Finset ℚ) (hc : ∀ e ∈ E, ∃ i, e.2 ∈ D i)
    (hEA : ∀ e ∈ E, e.1 ∈ A) (d : ℕ) :
    ∃ i : Fin t, ∃ F : Finset Edge, F ⊆ E ∧
      E.card ≤ t*(F.card + A.card*d) ∧
      (∀ e : ↥F, mate e ∈ D i) ∧
      (∀ x : ↥(vertices F), d ≤ UniformGraphWalk.degree (owner F) x) := by
  obtain ⟨i,hi⟩ := select_bin E ht D hc
  let B := binEdges E (D i)
  let F := trim B d
  have hB := trim_card_loss A B d (fun e he => hEA e (Finset.mem_filter.mp he).1)
  refine ⟨i,F, (Finset.filter_subset _ _).trans (Finset.filter_subset _ _),
    hi.trans (Nat.mul_le_mul_left _ hB),?_,?_⟩
  · intro e
    exact (Finset.mem_filter.mp (Finset.mem_filter.mp e.property).1).2
  · intro x
    rw [physical_degree]
    exact (trim_exact_row B d x.val x.property).2

noncomputable def powerBin (A R : Finset ℚ) (n lam : ℝ) (i : ℕ) : Finset ℚ := by
  classical
  exact A.filter (fun y => n^((i:ℝ)*lam) ≤ ((AffineCollision.Partner.ball A R y).card : ℝ) ∧
    ((AffineCollision.Partner.ball A R y).card : ℝ) ≤ n^(((i+1:ℕ):ℝ)*lam))

/-- The number of bins is fixed by t*lam ≥ 1. Endpoints of ranges are
allowed to overlap; the finite incidence argument does not require cells
to be disjoint. -/
theorem power_bins_cover (A R : Finset ℚ) (n lam : ℝ) (t : ℕ)
    (hn : 1 ≤ n) (hlam : 0 ≤ lam) (ht : 1 ≤ (t:ℝ)*lam)
    (hOne : 1 ∈ R) (hA : (A.card : ℝ) ≤ n)
    (y : ℚ) (hy : y ∈ A) :
    ∃ i : Fin (t+1), y ∈ powerBin A R n lam i := by
  classical
  let d : ℝ := ((AffineCollision.Partner.ball A R y).card : ℝ)
  let S := (Finset.univ : Finset (Fin (t+1))).filter
    (fun i => n^((i.val:ℝ)*lam) ≤ d)
  let f (i : Fin (t+1)) := i.val
  have hd0 : 1 ≤ d := by
    have hu : y ∈ AffineCollision.Partner.ball A R y :=
      Finset.mem_inter.mpr ⟨hy,Finset.mem_image.mpr ⟨1,hOne,by simp⟩⟩
    have hc : 1 ≤ (AffineCollision.Partner.ball A R y).card := Finset.card_pos.mpr ⟨y,hu⟩
    dsimp [d]
    exact_mod_cast hc
  have hdA : (AffineCollision.Partner.ball A R y).card ≤ A.card :=
    Finset.card_le_card Finset.inter_subset_left
  have hd1' : d ≤ (A.card:ℝ) := by dsimp [d]; exact_mod_cast hdA
  have hd1 : d ≤ n := hd1'.trans hA
  have hS : S.Nonempty := ⟨0,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by simpa using hd0⟩⟩
  obtain ⟨i,hi,hmax⟩ := Finset.exists_max_image S f hS
  have hlow := (Finset.mem_filter.mp hi).2
  have hu : d ≤ n^(((i.val+1:ℕ):ℝ)*lam) := by
    by_cases h : i.val < t
    · let j : Fin (t+1) := ⟨i.val+1,by omega⟩
      by_contra! hfail
      have hj : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hfail.le⟩
      have hh := hmax j hj
      change i.val + 1 ≤ i.val at hh
      omega
    · have he : i.val = t := by omega
      have hinc : (t:ℝ)*lam ≤ ((i.val+1:ℕ):ℝ)*lam := by
        rw [he]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.le_succ t) hlam
      calc
        _ ≤ n := hd1
        _ = n^(1:ℝ) := (Real.rpow_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hn (ht.trans hinc)
  exact ⟨i,Finset.mem_filter.mpr ⟨hy,hlow,hu⟩⟩

#print axioms power_bins_cover
#print axioms select_bin
#print axioms trim_card_loss
#print axioms physical_degree
#print axioms prepare
end AffineCollision.GraphBinPrune

