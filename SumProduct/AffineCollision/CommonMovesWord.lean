import SumProduct.AffineCollision.CommonMoves
import SumProduct.AffineCollision.Definitions

open scoped BigOperators
namespace AffineCollision
namespace CommonMoves

universe u

/-- The recursive presentation enumerates exactly the original ordered addresses. -/
def wordsEquiv (ι : Type u) : (m : ℕ) → Words ι m ≃ (Fin m → ι)
  | 0 =>
    { toFun := fun _ i => i.elim0
      invFun := fun _ => PUnit.unit
      left_inv := by intro x; cases x; rfl
      right_inv := by intro f; funext i; exact i.elim0 }
  | m+1 =>
    { toFun := fun z => Fin.cons z.1 (wordsEquiv ι m z.2)
      invFun := fun f => (f 0, (wordsEquiv ι m).symm fun i => f i.succ)
      left_inv := by
        intro z
        apply Prod.ext
        · change Fin.cons (α := fun _ : Fin (m+1) => ι)
            z.1 ((wordsEquiv ι m) z.2) 0 = z.1
          exact Fin.cons_zero _ _
        · simp only [Fin.cons_succ, Equiv.symm_apply_apply]
      right_inv := by
        intro f
        funext i
        refine Fin.cases ?_ (fun j => ?_) i
        · exact Fin.cons_zero _ _
        · simp only [Fin.cons_succ, Equiv.apply_symm_apply] }

lemma weight_of_wordsEquiv {ι : Type*} [Fintype ι] (μ : Law ι) (m : ℕ) (u : Words ι m) :
    wt μ.mass u = wordWeight μ (wordsEquiv ι m u) := by
  induction m with
  | zero => simp [wt,wordWeight]
  | succ m ih => rw [wordWeight,Fin.prod_univ_succ]; simp [wordsEquiv,wt,ih,wordWeight]

lemma value_of_wordsEquiv {ι G : Type*} [AddCommMonoid G] (v : ι → G) (m : ℕ)
    (u : Words ι m) : wordVal v u = ∑ i, v (wordsEquiv ι m u i) := by
  induction m with
  | zero => simp [wordVal]
  | succ m ih => rw [Fin.sum_univ_succ]; simp [wordsEquiv,wordVal,ih]

lemma pairMatch_eq_collision {ι G : Type*} [Fintype ι] [AddCommMonoid G] [DecidableEq G]
    (μ : Law ι) (v : ι → G) (m : ℕ) :
    pairMatch (wt μ.mass (k := m)) (wordVal v) (wordVal v) =
      collision μ (fun u : Word ι m => ∑ i, v (u i)) := by
  classical
  unfold pairMatch collision
  apply Fintype.sum_equiv (wordsEquiv ι m)
  intro a
  apply Fintype.sum_equiv (wordsEquiv ι m)
  intro b
  rw [weight_of_wordsEquiv, weight_of_wordsEquiv, value_of_wordsEquiv, value_of_wordsEquiv]
  by_cases hh : (∑ i, v (wordsEquiv ι m a i)) = ∑ i, v (wordsEquiv ι m b i)
  · simp [hh]
  · simp [hh]

lemma returns_card {ι W G : Type*} [Fintype W] [AddCommGroup G] [DecidableEq G]
    (place : W → G) (v : ι → G) (i : ι) :
    returns place v i = ((Finset.univ.filter
      (fun a : W => ∃ b, place b = place a + v i)).card:ℝ) := by
  classical
  rw [Finset.card_filter, Nat.cast_sum]
  unfold returns
  apply Finset.sum_congr rfl
  intro a ha
  split_ifs <;> norm_num

theorem common_moves_collision {ι W G : Type*} [Fintype ι] [Fintype W]
    [Nonempty W] [DecidableEq W] [AddCommGroup G] [DecidableEq G]
    (place : W → G) (inj : Function.Injective place) (v : ι → G) (μ : Law ι)
    (p : ℝ) (hp : 0 ≤ p) (hret : ∀ i, p*(Fintype.card W:ℝ) ≤ returns place v i)
    (m : ℕ) :
    p^(2*m) ≤ (Fintype.card W:ℝ)*collision μ (fun u : Word ι m => ∑ i, v (u i)) := by
  rw [← pairMatch_eq_collision]
  exact common_moves_lower place inj v μ.mass μ.nonneg μ.total p hp hret m

#print axioms common_moves_collision

end CommonMoves
end AffineCollision

