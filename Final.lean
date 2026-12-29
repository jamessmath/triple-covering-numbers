import DotLean002.FinalCrossLink
import DotLean002.Representatives
import DotLean002.GeometryLink
import DotLean002.ThresholdClassify
import DotLean002.UpperConstruction
open Finset
namespace DotLean002
namespace Link
variable {q m : ℕ} {P I : Type*} [Fintype P] [DecidableEq P] [Fintype I] [DecidableEq I]

/-- The exact clean classification needed by Theorem 1.4, including the
hypothetical q=6 plane without assuming nonexistence of that plane. -/
theorem clean_plane_classification (L : Link q m P I) (hq : 4 ≤ q) (hm : q ≤ m) :
    CleanPlane L := by
  obtain ⟨R,hR,hInd,hcard,hmax⟩ := L.maximum_representatives (by omega) hm
  have hmul := L.rep_clean_multiplicity_le (by omega : 2 ≤ q)
  have hdirty := L.moment_dirty_count_bound
  by_cases hlarge : 7 ≤ q
  · exact L.geo_classify_large hlarge hm hmul hdirty hR hInd hcard hmax
  · exact L.geo_classify_threshold ⟨hq,by omega⟩ hm hmul hdirty hR hInd hcard hmax
end Link

/-- Theorem 1.4, unrestricted integer-order lower bound. -/
theorem C_triple_lower (q : ℕ) (hq : 4 ≤ q) :
    q*planeSize q+1 ≤ coveringNumber (q*planeSize q) (planeSize q) 3 := by
  exact diagonal_lower_of_clean_plane (fun n hn B h x =>
    (actualLink hn h le_rfl x).clean_plane_classification hn le_rfl) q hq

/-- Theorem 1.4, precisely the prime-power equality. -/
theorem C_triple_exact (q : ℕ) (hq : 4 ≤ q) (hpp : IsPrimePow q) :
    coveringNumber (q^3+q^2+q) (q^2+q+1) 3 = q^3+q^2+q+1 := by
  have hl := C_triple_lower q hq
  have hu := pg_upper_isPrimePow q hq hpp
  have hv : q * planeSize q = q^3+q^2+q := by unfold planeSize; ring
  have hr : planeSize q = q^2+q+1 := by unfold planeSize; ring
  rw [hv,hr] at hl hu
  exact le_antisymm hu hl

#print axioms C_triple_lower
#print axioms C_triple_exact
end DotLean002
