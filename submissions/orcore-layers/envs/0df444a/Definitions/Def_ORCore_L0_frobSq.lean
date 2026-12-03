-- Graph-refinement submission | Definitions.Def_ORCore_L0_frobSq
-- name    : ORCore_L0_frobSq
-- status  : Definition
-- title:
--   frobSq: the shared form of 9 local definitions (9 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 9 definitions of the base
--   snapshot, written in 9 definition files under names such as `frobSq`, `frob2`. Text taken from
--   `GaussianMatrix.frobSq` in `Definitions.Def_GaussianMatrix_basic`.

import Mathlib

open MeasureTheory ProbabilityTheory
open scoped Matrix

namespace ORCore

noncomputable section

/-- Shared form of 9 local definitions (`frobSq`, `frob2`). -/
def frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) : ℝ :=
  ∑ i, ∑ j, A i j ^ 2

end

end ORCore
