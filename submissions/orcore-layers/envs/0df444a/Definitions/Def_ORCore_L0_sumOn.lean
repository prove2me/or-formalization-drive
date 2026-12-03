-- Graph-refinement submission | Definitions.Def_ORCore_L0_sumOn
-- name    : ORCore_L0_sumOn
-- status  : Definition
-- title:
--   sumOn: the shared form of 28 local definitions (27 files, 23 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 28 definitions of the base
--   snapshot, written in 27 definition files under names such as `mass`, `SumOver`, `xSum`, `xsum`.
--   Text taken from `FordFulkerson58.ArcChain.chainLength` in
--   `Definitions.Def_FordFulkerson58_ArcChain_Labeling`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 28 local definitions (`mass`, `SumOver`, `xSum`, `xsum`). -/
def sumOn {E : Type*} (l : E → ℝ) (C : Finset E) : ℝ :=
  ∑ e ∈ C, l e

end

end ORCore
