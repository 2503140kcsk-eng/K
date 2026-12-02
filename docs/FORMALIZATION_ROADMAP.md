# Ω-RH formalization and proof-audit roadmap

**Purpose:** Decompose the Ω-RH definitions, implications, and finite test cases into machine-checkable units. This is a research plan, not a claim that any pillar of Ω-RH has been proved.

## 1. Formalization rules

1. Separate definitions from conjectures. Do not encode R, T, I, or S as hidden fields of a structure and then present consequences as proved theorems.
2. State unresolved assertions as explicit propositions or conjectures.
3. Do not use sorry, admit, or undocumented axioms in results labelled PROVED.
4. AI theorem-prover tools may propose lemmas and tactics, but final acceptance must come from the trusted proof kernel.
5. Keep weak functorial transfer separate from strong compatibility at ramified and archimedean places.
6. Mark numerical and finite computations as COMPUTED, never as proofs of analytic continuation, RH, or limiting distributions.

## 2. Suggested Lean 4 / Mathlib modules

| Module | Responsibility | First check |
|---|---|---|
| OmegaRH.Basic.CompletedLFunction | Abstract completed L-function interface, conductor, functional equation | Verify the two conductor conventions and their conversion |
| OmegaRH.Basic.NormTwist | Norm twist and central-character normalization | Prove the exponent cancellation and D2 shift sign |
| OmegaRH.Basic.ZeroSymmetry | Zero multisets, multiplicity, duality and conjugation | Derive the two dual-zero maps without confusing them |
| OmegaRH.Selberg.Class | Five Selberg axioms, degree, primitive elements | Check normalization and factorization definitions |
| OmegaRH.Langlands.WeakTransfer | Almost-all unramified Satake matching and isobaric decomposition | Ensure weak transfer does not imply full local equality |
| OmegaRH.Ramanujan.Tempered | Finite and archimedean temperedness | Define Satake absolute-value-one consequences |
| OmegaRH.Zeros.GrandSimplicity | Contragradient quotient and occurrence-indexed zero ordinates | Preserve multiplicities and formulate global Q-linear independence |
| OmegaRH.Statistics.PointMeasure | Locally finite point measures and vague topology | Define normalized point measures and finite-window restrictions |
| OmegaRH.Statistics.SineKernel | Unit-intensity sine-kernel determinantal process | Define kernel and correlation functions; keep full convergence conjectural |
| OmegaRH.Statistics.JointIndependence | Shared-height joint convergence | State S2 with one common random height and each factor's own density |
| OmegaRH.Families.OneLevelDensity | Admissible family data, weights, conductors and symmetry types | Make the S3 family quantifiers explicit |
| OmegaRH.Consequences.HeckeERH | Conditional L1+R consequence for Hecke L-functions | Track omitted local factors and their zero-free half-plane |
| OmegaRH.Consequences.PrimeRaces | Explicit formula, B2 almost periodicity and Kronecker-Weyl | State the race-specific analytic remainder assumptions |

Do not attempt to construct the entire Langlands category before the foundations are stable. Start with abstract interfaces, then instantiate GL1 and established special cases. A theorem on an abstract interface is not a theorem about actual automorphic representations until the interface assumptions are proved for those representations.

## 3. Order of work

### Phase A — Definition audit
- D2: central-character twist and sign.
- D3/D4: completed-function and conductor conventions.
- D5: dual, conjugate, functional-equation symmetries and zero strip.
- D8: occurrence identity and multiplicity.
- D9: local density and separation of arithmetic and analytic conductor.

### Phase B — Established foundations
- Gamma function and complex-analysis zero maps.
- Reuse Mathlib Riemann zeta and Dirichlet L-series results only after checking current source declarations and assumptions.
- Formalize the GL1 case and selected classical examples.
- Use GAP for finite-group calculations, then independently formalize finite examples in Lean or MathComp/Rocq.

### Phase C — Conditional implications
- Formalize Artin factorization for P2 with complete-factor compatibility hypotheses.
- Formalize P3 with weak transfer plus separate control of omitted local factors.
- Keep source temperedness, transfer temperedness, and real isobaric shifts as separate propositions.

### Phase D — The strongest conjectural layers
- State I as Q-linear independence of every finite subset of the global occurrence-indexed zero family.
- State S1 as vague convergence of point processes, not merely restricted correlation formulas.
- State S2 using the same random height for every component in each finite tuple.
- State S3 for every admissible family and the specified full test-function class.
- Do not mark any of these as proved until a complete proof exists.

## 4. Computational experiment protocol

| Tool | Experimental task | Limitation |
|---|---|---|
| GAP | Finite Galois groups, character tables, permutation representations, Artin factors | Finite examples do not prove strong Artin in general |
| SageMath | Small-level modular forms, characters, numerical zeros and statistics | Numerical evidence is not a zero-location proof |
| FLINT | Exact and arbitrary-precision integer, polynomial and number-theoretic arithmetic | Numerical approximations are not certified analytic arguments |
| SymPy / Wolfram | Twist signs, Gamma factors and finite Euler-factor algebra | Symbolic simplification is not a proof of analytic continuation |
| Macaulay2 / Singular | Polynomial ideals, Gröbner bases and finite algebraic relations | Finite algebra is not a proof about infinite L-functions |
| cvc5 | Finite algebraic constraints, integer/rational constraints and counterexample search | SMT does not prove RH or analytic limiting theorems |
| Deepnote | Reproducible notebooks for height windows, spacing statistics and family averages | Use only within confirmed free quota; numerical output remains COMPUTED |

Every experiment should save inputs, software versions, random seed, precision, error bounds and outputs. Approximate zeros must not be silently promoted to exact zeros.

## 5. CI and proof-audit gates

The first CI stage should check Markdown links, document structure and reproducible metadata. When the Lean package is introduced, pin the Lean toolchain and Mathlib revision together; do not guess an unverified version.

Required gates for formal proof additions:
- Clean build.
- Audit for sorry, admit and unapproved axioms.
- Save axiom reports for all headline theorems.
- Keep tactic suggestions separate from kernel-checked proof terms.
- Independently formalize selected finite lemmas in Rocq/MathComp or Isabelle when practical.
- Record exact assumptions, normalization, number field, local conditions and source version for every imported theorem.

## 6. Current status

- [x] Inspect the initial K repository and default branch.
- [x] Add the Ω-RH definition draft with normalization and quantifier corrections.
- [x] Inventory the retrievable public starred repositories and assign research roles.
- [x] Pin Lean 4.36.0 and Mathlib v4.36.0 (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`) and add a `lake-manifest.json` locking Mathlib's transitive dependencies.
- [x] Formalize D2 central-exponent cancellation/uniqueness, triviality of the positive-real central character, and the algebraic inverse vertical-shift identity.
- [x] Formalize D5 abstract zero-set symmetry from the functional equation and conjugation law, including multiplicity preservation for a general nonvanishing analytic factor.
- [x] Prove conjugation-side finite multiplicity preservation from the iterated-derivative conjugation identity, with analyticity and finite-order hypotheses explicit.
- [x] Prove that the D5 coordinate map `s(z)=1/2+i z` preserves analytic vanishing order, then state functional-equation multiplicity reflection `z ↦ -z` and conjugation/duality reflection `z ↦ -star z` directly in ordinate coordinates.
- [x] Add the six ordinate-coordinate lemmas to `AxiomAudit.lean`; CI run `46916288332` passed every stage. The new declarations report only `[propext, Classical.choice, Quot.sound]`.
- [x] Specialize the reflection and multiplicity lemmas to the conductor/root-number factor written with the complex exponential.
- [ ] Instantiate the completed GL1 L-functions.
- [ ] Formalize P2 and P3 with explicit hypotheses.
- [ ] Create statement blueprints for I, S1, S2 and S3.
- [x] Add Lean CI and source audit for `sorry` / `admit`.
- [x] Add an axiom-report target using `#print axioms` for the D2/D5 foundation, zero-set, and multiplicity lemmas; audited statements report only `[propext, Classical.choice, Quot.sound]`.
- [x] Run GitHub Actions after adding the manifest and after adding the D5 ordinate-coordinate theorems; Lean build, explicit library build, sorry/admit scan, and axiom report all succeeded.

**Status disclaimer:** The Lean sources prove D2's normalization algebra and abstract D4/D5 zero reflection, conjugation symmetry, and analytic multiplicity transport, including direct theorems in the D5 ordinate coordinate `s(z)=1/2+i z`. The conjugation theorem assumes analyticity and finite order at the relevant paired points; the functional-equation theorem assumes a nonvanishing analytic factor. The conductor/root-number factor is represented by a complex exponential and shown nonzero/analytic. These are conditional foundations: actual automorphic representations and completed automorphic L-functions are not instantiated, the hypotheses are not proved for the full automorphic universe, the full zero strip is not established, and all pillars R/L/T/I/S remain unproved.
