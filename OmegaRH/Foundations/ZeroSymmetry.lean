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


open scoped ComplexConjugate

/-- Iterated derivatives commute with complex conjugation on both the input
and output. This follows from Mathlib's holomorphic conjugate-reflection
derivative identity. -/
theorem iteratedDeriv_conj_conj (F : ℂ → ℂ) :
    ∀ n : ℕ,
      iteratedDeriv n (conj ∘ F ∘ conj) =
        conj ∘ iteratedDeriv n F ∘ conj := by
  intro n
  induction n with
  | zero =>
      funext z
      simp
  | succ n ih =>
      rw [iteratedDeriv_succ, iteratedDeriv_succ, ih]
      exact deriv_conj_conj

/-- Under the unitary conjugation identity, all iterated derivatives of the
dual function are the conjugates of those of the original function. -/
theorem iteratedDeriv_conjugate_relation
    (F G : ℂ → ℂ) (n : ℕ) (z : ℂ)
    (hConj : ∀ s, G s = star (F (star s))) :
    iteratedDeriv n G z = star (iteratedDeriv n F (star z)) := by
  have hfun : G = conj ∘ F ∘ conj := by
    funext w
    simpa [Complex.star_def] using hConj w
  rw [hfun]
  have h := congrFun (iteratedDeriv_conj_conj F n) z
  simpa [Complex.star_def] using h

/-- Complex conjugation preserves finite analytic zero multiplicity.
The finite-order hypothesis excludes a function that vanishes identically
on a neighbourhood; for nonzero completed L-functions this is the relevant
case at their isolated zeros. -/
theorem analyticOrderAt_conjugation_finite
    (F G : ℂ → ℂ) (z : ℂ)
    (hF : AnalyticAt ℂ F (star z))
    (hG : AnalyticAt ℂ G z)
    (hGfinite : analyticOrderAt G z ≠ ⊤)
    (hConj : ∀ s, G s = star (F (star s))) :
    analyticOrderAt G z = analyticOrderAt F (star z) := by
  let n : ℕ := analyticOrderNatAt G z
  have hn : analyticOrderAt G z = (n : ℕ∞) := by
    exact (Nat.cast_analyticOrderNatAt hGfinite).symm
  have hcharG :
      (∀ k < n, iteratedDeriv k G z = 0) ∧ iteratedDeriv n G z ≠ 0 := by
    exact (analyticOrderAt_eq_nat_iff_iteratedDeriv_eq_zero hG).1 (by
      simpa [n] using hn)
  have hcharF :
      (∀ k < n, iteratedDeriv k F (star z) = 0) ∧
        iteratedDeriv n F (star z) ≠ 0 := by
    constructor
    · intro k hk
      have hzero := hcharG.1 k hk
      have hrel := iteratedDeriv_conjugate_relation F G k z hConj
      apply star_injective
      simpa [hrel] using hzero
    · intro hzero
      have hrel := iteratedDeriv_conjugate_relation F G n z hConj
      apply hcharG.2
      rw [hrel, hzero]
      simp
  have horderF :
      analyticOrderAt F (star z) = (n : ℕ∞) :=
    (analyticOrderAt_eq_nat_iff_iteratedDeriv_eq_zero hF).2 hcharF
  calc
    analyticOrderAt G z = (n : ℕ∞) := hn
    _ = analyticOrderAt F (star z) := horderF.symm



/-- Complex conjugation of a critical-line point corresponds to z ↦ -star z. -/
theorem criticalLinePoint_star (z : ℂ) :
    star (criticalLinePoint z) = criticalLinePoint (-star z) := by
  simp [criticalLinePoint]

/-- The critical-line parametrization is analytic at every point. -/
theorem criticalLinePoint_analytic (z : ℂ) :
    AnalyticAt ℂ criticalLinePoint z := by
  change AnalyticAt ℂ (fun w : ℂ => (1 / 2 : ℂ) + Complex.I * w) z
  fun_prop

/-- The derivative of the critical-line parametrization is the nonzero
constant i. -/
theorem criticalLinePoint_deriv (z : ℂ) :
    deriv criticalLinePoint z = Complex.I := by
  change deriv (fun w : ℂ => (1 / 2 : ℂ) + Complex.I * w) z = Complex.I
  rw [deriv_const_add]
  exact deriv_const_mul_id Complex.I

/-- The critical-line coordinate is an analytic local parameter with
nonzero derivative, so it preserves analytic vanishing order. -/
theorem analyticOrderAt_criticalLinePoint (F : ℂ → ℂ) (z : ℂ) :
    analyticOrderAt (F ∘ criticalLinePoint) z =
      analyticOrderAt F (criticalLinePoint z) := by
  apply analyticOrderAt_comp_of_deriv_ne_zero (criticalLinePoint_analytic z)
  rw [criticalLinePoint_deriv]
  norm_num

/-- The functional-equation multiplicity reflection stated directly in the
unfolded D5 zero-ordinate coordinate z ↦ 1/2 + i z. -/
theorem centeredAnalyticOrderAt_functional_eq
    (F G A : ℂ → ℂ) (z : ℂ)
    (hA : AnalyticAt ℂ A (criticalLinePoint z))
    (hG : AnalyticAt ℂ G (criticalLinePoint (-z)))
    (hA0 : A (criticalLinePoint z) ≠ 0)
    (hFE : ∀ s, F s = A s * G (1 - s)) :
    analyticOrderAt (F ∘ criticalLinePoint) z =
      analyticOrderAt (G ∘ criticalLinePoint) (-z) := by
  have hG' : AnalyticAt ℂ G (1 - criticalLinePoint z) := by
    rw [criticalLinePoint_neg]
    exact hG
  calc
    analyticOrderAt (F ∘ criticalLinePoint) z =
        analyticOrderAt F (criticalLinePoint z) :=
      analyticOrderAt_criticalLinePoint F z
    _ = analyticOrderAt G (1 - criticalLinePoint z) :=
      analyticOrderAt_functional_eq F G A (criticalLinePoint z)
        hA hG' hA0 hFE
    _ = analyticOrderAt (G ∘ criticalLinePoint) (-z) := by
      calc
        analyticOrderAt G (1 - criticalLinePoint z) =
            analyticOrderAt G (criticalLinePoint (-z)) := by
          rw [criticalLinePoint_neg]
        _ = analyticOrderAt (G ∘ criticalLinePoint) (-z) :=
          (analyticOrderAt_criticalLinePoint G (-z)).symm

/-- The conjugation multiplicity law in D5's zero-ordinate coordinate.
It states equality of multiplicities at z for the dual function and at
-star z for the original function. -/
theorem centeredAnalyticOrderAt_conjugation_finite
    (F G : ℂ → ℂ) (z : ℂ)
    (hF : AnalyticAt ℂ F (criticalLinePoint (-star z)))
    (hG : AnalyticAt ℂ G (criticalLinePoint z))
    (hGfinite : analyticOrderAt G (criticalLinePoint z) ≠ ⊤)
    (hConj : ∀ s, G s = star (F (star s))) :
    analyticOrderAt (G ∘ criticalLinePoint) z =
      analyticOrderAt (F ∘ criticalLinePoint) (-star z) := by
  let neg : ℂ → ℂ := fun w => -w
  let Fline : ℂ → ℂ := F ∘ criticalLinePoint
  let Gline : ℂ → ℂ := G ∘ criticalLinePoint
  let H : ℂ → ℂ := Fline ∘ neg
  have hFline : AnalyticAt ℂ Fline (neg (star z)) := by
    have hq : AnalyticAt ℂ criticalLinePoint (neg (star z)) :=
      criticalLinePoint_analytic (neg (star z))
    simpa [Fline, neg] using hF.comp hq
  have hneg : AnalyticAt ℂ neg (star z) := by
    fun_prop
  have hH : AnalyticAt ℂ H (star z) := by
    exact hFline.comp hneg
  have hGline : AnalyticAt ℂ Gline z :=
    hG.comp (criticalLinePoint_analytic z)
  have hGlineFinite : analyticOrderAt Gline z ≠ ⊤ := by
    change analyticOrderAt (G ∘ criticalLinePoint) z ≠ ⊤
    rw [analyticOrderAt_criticalLinePoint]
    exact hGfinite
  have hConjLine : ∀ w, Gline w = star (H (star w)) := by
    intro w
    change G (criticalLinePoint w) =
      star (F (criticalLinePoint (-star w)))
    calc
      G (criticalLinePoint w) =
          star (F (star (criticalLinePoint w))) := hConj _
      _ = star (F (criticalLinePoint (-star w))) := by
        rw [criticalLinePoint_star]
  have hOrderConj :
      analyticOrderAt Gline z = analyticOrderAt H (star z) :=
    analyticOrderAt_conjugation_finite H Gline z
      hH hGline hGlineFinite hConjLine
  have hNegDeriv : deriv neg (star z) ≠ 0 := by
    have hderiv : deriv neg (star z) = -1 := by
      simp [neg]
    rw [hderiv]
    norm_num
  have hOrderNeg :
      analyticOrderAt H (star z) =
        analyticOrderAt Fline (neg (star z)) :=
    analyticOrderAt_comp_of_deriv_ne_zero hneg hNegDeriv
  calc
    analyticOrderAt (G ∘ criticalLinePoint) z =
        analyticOrderAt H (star z) := hOrderConj
    _ = analyticOrderAt (F ∘ criticalLinePoint) (-star z) := by
      simpa [Fline, H, neg] using hOrderNeg

end OmegaRH
