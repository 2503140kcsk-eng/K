# D5 Zero-Symmetry Implementation Plan

> **For agentic workers:** Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox syntax for tracking.

**Goal:** Formalize the zero-set transformations forced by the functional equation and conjugation compatibility in D5, and preserve analytic vanishing order under both transformations.

**Architecture:** Encode the critical-line coordinate by (s(z)=1/2+iz). Treat the functional equation and the unitary conjugation law as explicit hypotheses on a pair of completed functions (F,G:mathbb C\to\mathbb C), then prove the induced maps on zero ordinates. Separately formalize vanishing-order preservation for the holomorphic affine reflection (s\mapsto1-s); do not claim the conjugation multiplicity theorem until its antiholomorphic power-series transport is proved.

**Tech Stack:** Lean 4.36.0; Mathlib v4.36.0, commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

**Spec:** `docs/OMEGA_RH_SPEC_JA.md`, D4–D5.

## Global Constraints
- Do not change the mathematical normalization in D2.
- Functional-equation scalar `epsilon` must be nonzero.
- Use the centered coordinate `s(z) = (1/2 : ℂ) + Complex.I * z`.
- Distinguish zero-set symmetry from multiplicity preservation.
- Require analyticity at the relevant points before interpreting `analyticOrderAt` as vanishing multiplicity.
- Keep all five Ω-RH pillars intact; this milestone is a foundation lemma, not a proof of R.

## Review Focus
1. **Zero epsilon factor:** The reflection equivalence must explicitly fail without `epsilon ≠ 0`.
2. **Coordinate sign:** Verify `1 - s(z) = s(-z)`; the sign must not silently change.
3. **Conjugation orientation:** Use `G(s)=star(F(star s))), which induces `z ↦ -star z` in the dual zero set.
4. **Identically-zero analytic function:** `analyticOrderAt` may be `⊤`; do not coerce it to a finite natural multiplicity.
5. **Non-analytic input:** The analytic-order theorem must carry explicit analyticity hypotheses; the definition returns a junk value away from analyticity.

---

### Task 1: Coordinate and pointwise zero transformations

**Files:**
- Create: `OmegaRH/Foundations/ZeroSymmetry.lean`
- Modify: `OmegaRH.lean`

**Interfaces:**
- Produces `criticalLinePoint : ℂ → ℂ`
- Produces `centeredZeroSet : (ℂ → ℂ) → Set ℂ`
- Produces pointwise equivalences for `s ↦ 1-s` and `s ↦ star s`

- [x] Write the statements and an intentionally failing proof for the identities
  `1 - criticalLinePoint z = criticalLinePoint (-z)` and
  `star (criticalLinePoint (-star z)) = criticalLinePoint z`.
- [x] Run the Lean CI and verify that the new module fails for the expected incomplete proof, not a missing dependency.
- [x] Complete the algebraic identities and the pointwise functional-equation and conjugation zero equivalences.
- [x] Run `lake build OmegaRH`.

### Task 2: Set-level D5 symmetry

**Files:**
- Modify: `OmegaRH/Foundations/ZeroSymmetry.lean`

**Interfaces:**
- Consumes Task 1's `criticalLinePoint`, `centeredZeroSet`, and pointwise equivalences.
- Produces set equalities:
  `centeredZeroSet G = (fun z => -z) '' centeredZeroSet F` under the functional-equation hypothesis;
  `centeredZeroSet G = (fun z => -star z) '' centeredZeroSet F` under the conjugation hypothesis;
  `z ∈ centeredZeroSet F ↔ star z ∈ centeredZeroSet F` under both hypotheses.

- [x] Add set-level theorems and verify the set-image directions with explicit witnesses.
- [x] Run `lake build OmegaRH`.

### Task 3: Functional-equation multiplicity preservation

**Files:**
- Modify: `OmegaRH/Foundations/ZeroSymmetry.lean`

**Interfaces:**
- Consumes `criticalLinePoint`, the functional-equation hypothesis, and Mathlib's `analyticOrderAt` API.
- Produces a theorem equating `analyticOrderAt F (criticalLinePoint z)` and `analyticOrderAt G (criticalLinePoint (-z))` under `AnalyticAt` hypotheses and `epsilon ≠ 0`.

- [x] Verify the exact Mathlib v4.36.0 signatures for analytic vanishing-order multiplication and affine-composition APIs.
- [x] Prove the affine-reflection order theorem using derivative `-1`.
- [x] Run `lake build OmegaRH` and inspect the theorem's axiom report.

**Explicit non-goal for this milestone:** The order-preserving conjugation theorem for (s\mapsto\overline{F(\overline{s})}) is not asserted. It requires an additional proof transporting holomorphic power series through conjugation. The set-level zero relation is formalized now; D5's complete multiplicity statement remains pending until that local analytic lemma is proved.

### Task 4: CI and documentation

**Files:**
- Modify: `OmegaRH/AxiomAudit.lean`
- Modify: `docs/FORMALIZATION_ROADMAP_JA.md`
- Modify: `README.md`

- [x] Add `#print axioms` for the new zero-symmetry and multiplicity lemmas.
- [x] Verify no `sorry` or `admit` tokens remain in any Lean source on the latest code commit; the CI source audit passed.
- [x] Run the full GitHub Actions workflow including the expanded z-coordinate axiom audit and verify every step is successful (run `46916288332`, commit `0009e9f`).
- [x] Record precisely which D5 parts are proved and the remaining instantiation gap.
