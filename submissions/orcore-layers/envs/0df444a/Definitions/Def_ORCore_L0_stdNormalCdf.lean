-- Graph-refinement submission | Definitions.Def_ORCore_L0_stdNormalCdf
-- name    : ORCore_L0_stdNormalCdf
-- status  : Definition
-- title:
--   stdNormalCdf: the shared form of 16 local definitions (16 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 16 definitions of the base
--   snapshot, written in 16 definition files under names such as `Phi`, `stdNormalCdf`,
--   `stdNormalCDF`, `Φ`. Text taken from `Cohen2019.Robust.Phi` in
--   `Definitions.Def_Cohen2019_Robust_Phi`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 16 local definitions (`Phi`, `stdNormalCdf`, `stdNormalCDF`, `Φ`). -/
def stdNormalCdf (t : ℝ) : ℝ := cdf (gaussianReal 0 1) t

end

end ORCore
