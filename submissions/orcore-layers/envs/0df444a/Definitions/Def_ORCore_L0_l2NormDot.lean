-- Graph-refinement submission | Definitions.Def_ORCore_L0_l2NormDot
-- name    : ORCore_L0_l2NormDot
-- status  : Definition
-- title:
--   l2NormDot: the shared form of 9 local definitions (9 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 9 definitions of the base
--   snapshot, written in 9 definition files under names such as `euclNorm`, `eucNorm`, `enorm`, `l2`.
--   Text taken from `IQCAlg.Main.norm2` in `Definitions.Def_IQCAlg_Main_Setting`.

import Mathlib

open Matrix

namespace ORCore

noncomputable section

/-- Shared form of 9 local definitions (`euclNorm`, `eucNorm`, `enorm`, `l2`). -/
def l2NormDot {ι : Type*} [Fintype ι] (v : ι → ℝ) : ℝ :=
  Real.sqrt (v ⬝ᵥ v)

end

end ORCore
