import SlopesPhysicalEndgame
import SlopesPhysicalTupleDecoder
import SlopesBlockDecode

/-! Consume exact p-adic reading data from the genuine selected cells,
rather than passing an unexplained final tuple multiplicity premise. -/

namespace Dot3AC.SlopesActualCellEndgame

open scoped BigOperators Classical
open SlopesBlockRecords SlopesBlockQuotients SlopesBlockDecode
open SlopesPhysicalTupleDecoder SlopesPhysicalCellEnergy

theorem actual_tuple_fiber_cap {C I X : Type} [DecidableEq X] (d : ℕ)
    (cells : C → Finset X) (v : X → ℚ × ℚ) (q : Fin d → C)
    (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (record : Fin d → Record I) (B : ℕ)
    (later : ReadsLaterZero p hp width cells v (List.ofFn (fun i => (q i, record i))))
    (fiber : ∀ i (z : ReadTarget p hp width (record i)),
      ((cells (q i)).filter (fun x => read p hp width (record i) (v x) = z)).card ≤ B)
    (t : ℚ × ℚ) :
    ((Finset.univ : Finset (∀ i, ↑(cells (q i)))).filter
      (fun x => physicalSum (fun i (z : ↑(cells (q i))) => v z.val) x = t)).card ≤ B^d := by
  classical
  let xs : List (C × Record I) := List.ofFn (fun i => (q i, record i))
  have readCap (xr : C × Record I) (hr : xr ∈ xs)
      (z : ReadTarget p hp width xr.2) :
      ((cells xr.1).filter (fun x => read p hp width xr.2 (v x) = z)).card ≤ B := by
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp hr
    subst xr
    exact fiber i z
  have hc := actual_decoder_cap p hp width cells v xs B later readCap t
  have hx : (List.ofFn (fun i => cells (q i))).map Finset.toList =
      xs.map (fun xr => (cells xr.1).toList) := by
    simp [xs, List.map_ofFn, Function.comp_def]
  have hcount := tuple_fiber_le_ways v d (fun i => cells (q i)) t
  rw [hx] at hcount
  exact hcount.trans (by simpa [xs] using hc)

end Dot3AC.SlopesActualCellEndgame

#print axioms Dot3AC.SlopesActualCellEndgame.actual_tuple_fiber_cap
