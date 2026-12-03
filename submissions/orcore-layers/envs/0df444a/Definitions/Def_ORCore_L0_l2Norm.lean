-- Graph-refinement submission | Definitions.Def_ORCore_L0_l2Norm
-- name    : ORCore_L0_l2Norm
-- status  : Definition
-- title:
--   l2Norm: the shared form of 52 local definitions (52 files, 35 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 52 definitions of the base
--   snapshot, written in 52 definition files under names such as `norm2`, `eucNorm`, `euclNorm`,
--   `euclidNorm`. Text taken from `TensorNP.SymEigen.l2norm` in
--   `Definitions.Def_TensorNP_SymEigen_Defs`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 52 local definitions (`norm2`, `eucNorm`, `euclNorm`, `euclidNorm`). -/
def l2Norm {ι : Type*} [Fintype ι] (x : ι → ℝ) : ℝ :=
  Real.sqrt (∑ i, x i ^ 2)

end

end ORCore
