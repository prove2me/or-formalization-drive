-- Graph-refinement submission | Definitions.Def_ORCore_L1_stdNormalQuantile
-- name    : ORCore_L1_stdNormalQuantile
-- status  : Definition
-- title:
--   stdNormalQuantile: the shared form of 5 local definitions (5 files, 8 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 5 definitions of the base
--   snapshot, written in 5 definition files under names such as `PhiInvReal`, `gaussQuantile`,
--   `stdQuantile`, `PhiInv`. Text taken from `Cohen2019.Robust.PhiInvReal` in
--   `Definitions.Def_Cohen2019_Robust_Phi`.

import Mathlib
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 5 local definitions (`PhiInvReal`, `gaussQuantile`, `stdQuantile`, `PhiInv`). -/
def stdNormalQuantile (p : ℝ) : ℝ := sInf {t : ℝ | p ≤ ORCore.stdNormalCdf t}

end

end ORCore
