-- Graph-refinement submission | Definitions.Def_ORCore_L0_frobNorm
-- name    : ORCore_L0_frobNorm
-- status  : Definition
-- title:
--   frobNorm: the shared form of 8 local definitions (8 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 8 definitions of the base
--   snapshot, written in 8 definition files under names such as `frobNorm`, `frob`. Text taken from
--   `MKVDPP.Weak.frob` in `Definitions.Def_MKVDPP_Weak_Canonical`.

import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 8 local definitions (`frobNorm`, `frob`). -/
def frobNorm {ι κ : Type*} [Fintype ι] [Fintype κ] (a : Matrix ι κ ℝ) : ℝ :=
  Real.sqrt (∑ i, ∑ j, a i j ^ 2)

end

end ORCore
