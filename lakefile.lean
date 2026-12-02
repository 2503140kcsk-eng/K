import Lake
open Lake DSL

package omegaRH where
  version := v!"0.1.0"

/-!
Mathlib v4.36.0, pinned to its release commit.
The matching Lean toolchain is fixed in the lean-toolchain file.
-/
require "leanprover-community" / "mathlib" @ git "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"

@[default_target]
lean_lib OmegaRH
