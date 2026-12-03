-- Graph-refinement submission | Definitions.Def_ORCore_L0_boolSign
-- name    : ORCore_L0_boolSign
-- status  : Definition
-- title:
--   boolSign: the shared form of 22 local definitions (22 files, 21 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 22 definitions of the base
--   snapshot, written in 22 definition files under names such as `sgn`, `spin`, `signVal`, `pm`. Text
--   taken from `DRLogReg.Reformulation.sgn` in `Definitions.Def_DRLogReg_Reformulation_Core`.

import Mathlib

open MeasureTheory
open scoped ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 22 local definitions (`sgn`, `spin`, `signVal`, `pm`). -/
def boolSign (y : Bool) : ℝ := if y then 1 else -1

end

end ORCore
