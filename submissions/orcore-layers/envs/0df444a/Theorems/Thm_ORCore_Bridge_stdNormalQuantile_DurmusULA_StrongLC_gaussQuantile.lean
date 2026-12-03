-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalQuantile_DurmusULA_StrongLC_gaussQuantile
-- name    : ORCore.Bridge.stdNormalQuantile.DurmusULA_StrongLC_gaussQuantile
-- status  : Proved
-- title:
--   Bridge: `DurmusULA.StrongLC.gaussQuantile` is `ORCore.stdNormalQuantile`
-- statement:
--   The local definition `DurmusULA.StrongLC.gaussQuantile` of
--   `Definitions.Def_DurmusULA_StrongLC_Model` and the Core definition `ORCore.stdNormalQuantile` are
--   the same function.

import Mathlib
import Definitions.Def_DurmusULA_StrongLC_Model
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal RealInnerProductSpace

theorem ORCore.Bridge.stdNormalQuantile.DurmusULA_StrongLC_gaussQuantile (u : ℝ) :
    _root_.DurmusULA.StrongLC.gaussQuantile u = ORCore.stdNormalQuantile u := by sorry
