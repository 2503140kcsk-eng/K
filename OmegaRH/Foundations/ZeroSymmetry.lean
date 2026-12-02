module
public import Mathlib

@[expose] public section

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

/-- A nonvanishing functional-equation factor preserves zeros under z ↦ -z. -/
theorem zero_at_iff_neg_zero_of_factor
    (F G A : ℂ → ℂ)
    (hA : ∀ s, A s ≠ 0)
    (hFE : ∀ s, F s = A s * G (1 - s)) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      G (criticalLinePoint (-z)) = 0 := by
  rw [hFE (criticalLinePoint z), criticalLinePoint_neg]
  constructor
  · intro hz
    exact (mul_eq_zero.mp hz).resolve_left (hA _)
  · intro hz
    simp [hz]

/-- The constant-factor version of the functional-equation zero equivalence. -/
theorem zero_at_iff_neg_zero
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s)) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      G (criticalLinePoint (-z)) = 0 := by
  exact zero_at_iff_neg_zero_of_factor F G (fun _ => ε)
    (fun _ => hε) hFE z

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
theorem centeredZeroSet_functional_of_factor
    (F G A : ℂ → ℂ)
    (hA : ∀ s, A s ≠ 0)
    (hFE : ∀ s, F s = A s * G (1 - s)) :
    centeredZeroSet G = (fun z : ℂ => -z) '' centeredZeroSet F := by
  ext z
  change G (criticalLinePoint z) = 0 ↔
    ∃ w, F (criticalLinePoint w) = 0 ∧ -w = z
  constructor
  · intro hz
    refine ⟨-z, ?_, by simp⟩
    exact (zero_at_iff_neg_zero_of_factor F G A hA hFE (-z)).2
      (by simpa using hz)
  · rintro ⟨w, hw, rfl⟩
    exact (zero_at_iff_neg_zero_of_factor F G A hA hFE w).1 hw

/-- The constant-factor version of the dual zero-set reflection. -/
theorem centeredZeroSet_functional
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s)) :
    centeredZeroSet G = (fun z : ℂ => -z) '' centeredZeroSet F := by
  exact centeredZeroSet_functional_of_factor F G (fun _ => ε)
    (fun _ => hε) hFE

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
    exact (zero_at_iff_neg_star_zero F G hConj (-star z)).2
      (by simpa using hz)
  · rintro ⟨w, hw, rfl⟩
    exact (zero_at_iff_neg_star_zero F G hConj w).1 hw

/-- The functional equation and conjugation law imply conjugation symmetry of the
original zero ordinates, for an arbitrary nonvanishing analytic normalization factor. -/
theorem zero_ordinate_conjugation_invariant_of_factor
    (F G A : ℂ → ℂ)
    (hA : ∀ s, A s ≠ 0)
    (hFE : ∀ s, F s = A s * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      F (criticalLinePoint (star z)) = 0 := by
  have h1 := zero_at_iff_neg_zero_of_factor F G A hA hFE z
  have h2 := zero_at_iff_neg_star_zero F G hConj (star z)
  calc
    F (criticalLinePoint z) = 0 ↔ G (criticalLinePoint (-z)) = 0 := h1
    _ ↔ F (criticalLinePoint (star z)) = 0 := by
      simpa only [star_star] using h2.symm

/-- The constant-factor version of conjugation symmetry of zero ordinates. -/
theorem zero_ordinate_conjugation_invariant
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      F (criticalLinePoint (star z)) = 0 := by
  exact zero_ordinate_conjugation_invariant_of_factor F G (fun _ => ε)
    (fun _ => hε) hFE hConj z

/-- The set of original zero ordinates is invariant under complex conjugation. -/
theorem centeredZeroSet_conjugation_invariant_of_factor
    (F G A : ℂ → ℂ)
    (hA : ∀ s, A s ≠ 0)
    (hFE : ∀ s, F s = A s * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) :
    centeredZeroSet F = (star : ℂ → ℂ) '' centeredZeroSet F := by
  have hInv : ∀ z, F (criticalLinePoint z) = 0 ↔
      F (criticalLinePoint (star z)) = 0 := by
    intro z
    exact zero_ordinate_conjugation_invariant_of_factor F G A hA hFE hConj z
  ext z
  change F (criticalLinePoint z) = 0 ↔
    ∃ w, F (criticalLinePoint w) = 0 ∧ star w = z
  constructor
  · intro hz
    refine ⟨star z, ?_, by simp⟩
    exact (hInv z).mp hz
  · rintro ⟨w, hw, rfl⟩
    exact (hInv w).mp hw

/-- The constant-factor version of set-level conjugation symmetry. -/
theorem centeredZeroSet_conjugation_invariant
    (F G : ℂ → ℂ) (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = ε * G (1 - s))
    (hConj : ∀ s, G s = star (F (star s))) :
    centeredZeroSet F = (star : ℂ → ℂ) '' centeredZeroSet F := by
  exact centeredZeroSet_conjugation_invariant_of_factor F G (fun _ => ε)
    (fun _ => hε) hFE hConj

/-- Analytic vanishing order is preserved by a functional equation
F(s) = A(s) G(1-s) whenever A is analytic and nonzero at s. -/
theorem analyticOrderAt_functional_eq
    (F G A : ℂ → ℂ) (s : ℂ)
    (hA : AnalyticAt ℂ A s)
    (hG : AnalyticAt ℂ G (1 - s))
    (hA0 : A s ≠ 0)
    (hFE : ∀ z, F z = A z * G (1 - z)) :
    analyticOrderAt F s = analyticOrderAt G (1 - s) := by
  let r : ℂ → ℂ := fun z => 1 - z
  have hr : AnalyticAt ℂ r s := by
    fun_prop
  have hcomp : AnalyticAt ℂ (G ∘ r) s := hG.comp hr
  have hderiv : deriv r s ≠ 0 := by
    dsimp [r]
    simpa using (show (-1 : ℂ) ≠ 0 by norm_num)
  have hF : F = A * (G ∘ r) := by
    funext z
    exact hFE z
  have hAorder : analyticOrderAt A s = 0 :=
    (hA.analyticOrderAt_eq_zero).2 hA0
  calc
    analyticOrderAt F s = analyticOrderAt (A * (G ∘ r)) s := by rw [hF]
    _ = analyticOrderAt A s + analyticOrderAt (G ∘ r) s :=
      analyticOrderAt_mul hA hcomp
    _ = analyticOrderAt G (1 - s) := by
      rw [hAorder, zero_add]
      exact analyticOrderAt_comp_of_deriv_ne_zero hr hderiv


/-- The conductor-root-number factor in a completed functional equation,
with the power of the positive arithmetic conductor written using the
complex exponential and principal logarithm. -/
noncomputable def standardCompletedFactor
    (N : ℕ) (ε : ℂ) (s : ℂ) : ℂ :=
  ε * Complex.exp ((1 / 2 - s) * Complex.log (N : ℂ))

/-- The standard completed functional-equation factor is nonzero whenever
the root number is nonzero. The positivity condition on N records that N
is an arithmetic conductor; nonvanishing of the exponential itself is unconditional. -/
theorem standardCompletedFactor_ne_zero
    (N : ℕ) (hN : 0 < N) (ε : ℂ) (hε : ε ≠ 0) (s : ℂ) :
    standardCompletedFactor N ε s ≠ 0 := by
  unfold standardCompletedFactor
  exact mul_ne_zero hε (Complex.exp_ne_zero _)

/-- The standard completed functional-equation factor is analytic at every
complex point. -/
theorem standardCompletedFactor_analytic
    (N : ℕ) (ε : ℂ) (s : ℂ) :
    AnalyticAt ℂ (standardCompletedFactor N ε) s := by
  unfold standardCompletedFactor
  fun_prop

/-- For the conductor-root-number factor, the functional equation reflects
the zero ordinate by z ↦ -z. -/
theorem standardCompleted_zero_reflection
    (F G : ℂ → ℂ) (N : ℕ) (hN : 0 < N)
    (ε : ℂ) (hε : ε ≠ 0)
    (hFE : ∀ s, F s = standardCompletedFactor N ε s * G (1 - s))
    (z : ℂ) :
    F (criticalLinePoint z) = 0 ↔
      G (criticalLinePoint (-z)) = 0 := by
  exact zero_at_iff_neg_zero_of_factor F G
    (standardCompletedFactor N ε)
    (standardCompletedFactor_ne_zero N hN ε hε) hFE z

/-- The conductor-root-number factor also preserves analytic zero multiplicity
under the functional-equation reflection. -/
theorem standardCompleted_analyticOrder_reflection
    (F G : ℂ → ℂ) (N : ℕ) (hN : 0 < N)
    (ε : ℂ) (hε : ε ≠ 0) (s : ℂ)
    (hG : AnalyticAt ℂ G (1 - s))
    (hFE : ∀ z, F z = standardCompletedFactor N ε z * G (1 - z)) :
    analyticOrderAt F s = analyticOrderAt G (1 - s) := by
  exact analyticOrderAt_functional_eq F G
    (standardCompletedFactor N ε) s
    (standardCompletedFactor_analytic N ε s) hG
    (standardCompletedFactor_ne_zero N hN ε hε s) hFE

end OmegaRH
