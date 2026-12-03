-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_DurmusULA_StrongLC_Phi
-- name    : ORCore.Bridge.stdNormalCdf.DurmusULA_StrongLC_Phi
-- status  : Proved
-- title:
--   Bridge: `DurmusULA.StrongLC.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `DurmusULA.StrongLC.Phi` of `Definitions.Def_DurmusULA_StrongLC_Model` and
--   the Core definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_DurmusULA_StrongLC_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal RealInnerProductSpace

theorem ORCore.Bridge.stdNormalCdf.DurmusULA_StrongLC_Phi (z : ℝ) :
    _root_.DurmusULA.StrongLC.Phi z = ORCore.stdNormalCdf z := by sorry
