module
import Mathlib

namespace OmegaRH

/-- The point on the critical line with ordinate z. -/
noncomputable def criticalLinePoint (z : ℂ) : ℂ :=
  (1 / 2 : ℂ) + Complex.I * z

/-- Zero ordinates of a completed function, expressed on the critical line. -/
noncomputable def centeredZeroSet (F : ℂ → ℂ) : Set ℂ :=
  {z | F (criticalLinePoint z) = 0}

/-- The functional-equation reflection sends the critical-line ordinate z to -z. -/
theorem criticalLinePoint_neg (z : ℂ) :
    1 - criticalLinePoint z = criticalLinePoint (-z) := by
  unfold criticalLinePoint
  ring

/-- The conjugate-reflection coordinate identity. -/
theorem criticalLinePoint_neg_star (z : ℂ) :
    star (criticalLinePoint (-star z)) = criticalLinePoint z := by
  simp [criticalLinePoint]

/-- A nonzero functional-equation factor preserves zero occurrence under z ↦ -z. -/
theorem zero_at_iff_neg_zero
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s)) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      G (criticalLinePoint (-z)) = 0 := by
  rw [hFE (criticalLinePoint z), criticalLinePoint_neg]
  constructor
  · intro hz
    exact (mul_eq_zero.mp hz).resolve_left hε
  · intro hz
    simp [hz]

/-- Conjugation compatibility of a unitary pair induces z ↦ -star z on zeros. -/
theorem zero_at_iff_neg_star_zero
    (F G : ℂ → ℂ)
    (hConj : ∀ s, G s = star (F (star s))) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      G (criticalLinePoint (-star z)) = 0 := by
  rw [hConj (criticalLinePoint (-star z)), criticalLinePoint_neg_star]
  constructor
  · intro hz
    simp [hz]
  · intro hz
    have hz' := congrArg star hz
    simpa using hz'

/-- The functional equation identifies the dual zero set with the reflection -Z(F). -/
theorem centeredZeroSet_functional
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s)) :
    centeredZeroSet G = (fun z : ℂ => -z) '' centeredZeroSet F := by
  ext z
  change G (criticalLinePoint z) = 0 ↔
    ∃ w, F (criticalLinePoint w) = 0 ∧ -w = z
  constructor
  · intro hz
    refine ⟨-z, ?_, by simp⟩
    exact (zero_at_iff_neg_zero F G ε hε hFE (-z)).2 (by simpa using hz)
  · rintro ⟨w, hw, rfl⟩
    exact (zero_at_iff_neg_zero F G ε hε hFE w).1 hw

/-- Conjugation compatibility identifies the dual zero set with -star(Z(F)). -/
theorem centeredZeroSet_conjugate_dual
    (F G : ℂ → ℂ)
    (hConj : ∀ s, G s = star (F (star s))) :
    centeredZeroSet G = (fun z : ℂ => -star z) '' centeredZeroSet F := by
  ext z
  change G (criticalLinePoint z) = 0 ↔
    ∃ w, F (criticalLinePoint w) = 0 ∧ -star w = z
  constructor
  · intro hz
    refine ⟨-star z, ?_, by simp⟩
    exact (zero_at_iff_neg_star_zero F G hConj (-star z)).2 (by simpa using hz)
  · rintro ⟨w, hw, rfl⟩
    exact (zero_at_iff_neg_star_zero F G hConj w).1 hw

/-- Together, the two identities imply conjugation symmetry of the original zero set. -/
theorem zero_ordinate_conjugation_invariant
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      F (criticalLinePoint (star z)) = 0 := by
  have h1 := zero_at_iff_neg_zero F G ε hε hFE z
  have h2 := zero_at_iff_neg_star_zero F G hConj (star z)
  calc
    F (criticalLinePoint z) = 0 ↔ G (criticalLinePoint (-z)) = 0 := h1
    _ ↔ F (criticalLinePoint (star z)) = 0 := by
      simpa only [star_star] using h2.symm

/-- The set of original zero ordinates is invariant under complex conjugation. -/
theorem centeredZeroSet_conjugation_invariant
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) :
    centeredZeroSet F = (star : ℂ → ℂ) '' centeredZeroSet F := by
  have hInv : ∀ z, F (criticalLinePoint z) = 0 ↔
      F (criticalLinePoint (star z)) = 0 := by
    intro z
    exact zero_ordinate_conjugation_invariant F G ε hε hFE hConj z
  ext z
  change F (criticalLinePoint z) = 0 ↔
    ∃ w, F (criticalLinePoint w) = 0 ∧ star w = z
  constructor
  · intro hz
    refine ⟨star z, ?_, by simp⟩
    exact (hInv z).mp hz
  · rintro ⟨w, hw, rfl⟩
    exact (hInv w).mp hw

end OmegaRH
