module
public import Mathlib

@[expose] public section

/-!
# Ω-RH: norm-twist algebra

This file formalizes only the elementary exponent algebra in the normalization
of a unitary central character. It does **not** formalize automorphic
representations or prove any analytic statement about L-functions.
-/

namespace OmegaRH

/-- The real exponent of the positive-real central character after a
norm twist by the real parameter t. -/
def centralExponent (n : ℕ) (τ t : ℝ) : ℝ :=
  τ + (n : ℝ) * t

/-- The unique real norm-twist parameter that cancels the central exponent. -/
noncomputable def normalizingTwist (n : ℕ) (τ : ℝ) : ℝ :=
  -τ / (n : ℝ)

/-- The chosen twist cancels the positive-real central-character exponent. -/
theorem normalizingTwist_cancels
    (n : ℕ) (hn : 0 < n) (τ : ℝ) :
    centralExponent n τ (normalizingTwist n τ) = 0 := by
  unfold centralExponent normalizingTwist
  have hnR : (n : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hn)
  field_simp [hnR]
  ring

/-- There is no other real norm-twist parameter with this cancellation property. -/
theorem normalizingTwist_unique
    (n : ℕ) (hn : 0 < n) (τ t : ℝ)
    (h : centralExponent n τ t = 0) :
    t = normalizingTwist n τ := by
  have hnR : (n : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hn)
  have hmul : (n : ℝ) * t = -τ := by
    unfold centralExponent at h
    linarith
  unfold normalizingTwist
  calc
    t = ((n : ℝ) * t) / (n : ℝ) := by
      field_simp [hnR]
    _ = (-τ) / (n : ℝ) := by rw [hmul]

/-- A vertical shift of a completed function, using the convention
L(s, pi twisted by the norm character with parameter t) = L(s + it, pi). -/
def completedShift (Λ : ℂ → ℂ) (t : ℝ) (s : ℂ) : ℂ :=
  Λ (s + (t : ℂ) * Complex.I)

/-- Shifting by t and then by -t cancels exactly. -/
theorem completedShift_unshift
    (Λ : ℂ → ℂ) (t : ℝ) (s : ℂ) :
    completedShift Λ t (s - (t : ℂ) * Complex.I) = Λ s := by
  change Λ ((s - (t : ℂ) * Complex.I) + (t : ℂ) * Complex.I) = Λ s
  congr 1
  ring


/-- The positive-real central character after a norm twist, written using
\(x^{i\sigma}=\exp(i\sigma\log x)\). -/
noncomputable def positiveRealCentralCharacter
    (n : ℕ) (τ t x : ℝ) : ℂ :=
  Complex.exp
    ((↑(centralExponent n τ t * Real.log x) : ℂ) * Complex.I)

/-- The normalizing twist makes the central character trivial on positive reals. -/
theorem normalizingTwist_character_trivial
    (n : ℕ) (hn : 0 < n) (τ x : ℝ) :
    positiveRealCentralCharacter n τ (normalizingTwist n τ) x = 1 := by
  unfold positiveRealCentralCharacter
  rw [normalizingTwist_cancels n hn τ]
  simp

end OmegaRH
