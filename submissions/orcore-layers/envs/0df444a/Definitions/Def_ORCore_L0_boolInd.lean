-- Graph-refinement submission | Definitions.Def_ORCore_L0_boolInd
-- name    : ORCore_L0_boolInd
-- status  : Definition
-- title:
--   boolInd: the shared form of 14 local definitions (14 files, 14 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 14 definitions of the base
--   snapshot, written in 14 definition files under names such as `ind`, `bit`, `truth`, `yval`. Text
--   taken from `UnderstandingML.labelR` in `Definitions.Def_UnderstandingML_Online`.

import Mathlib

open MeasureTheory
open scoped InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 14 local definitions (`ind`, `bit`, `truth`, `yval`). -/
def boolInd (y : Bool) : ℝ := if y then 1 else 0

end

end ORCore
