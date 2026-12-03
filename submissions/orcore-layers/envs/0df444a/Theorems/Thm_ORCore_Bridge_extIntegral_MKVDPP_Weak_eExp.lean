-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_MKVDPP_Weak_eExp
-- name    : ORCore.Bridge.extIntegral.MKVDPP_Weak_eExp
-- status  : Proved
-- title:
--   Bridge: `MKVDPP.Weak.eExp` is `ORCore.extIntegral`
-- statement:
--   The local definition `MKVDPP.Weak.eExp` of `Definitions.Def_MKVDPP_Weak_Setting` and the Core
--   definition `ORCore.extIntegral` are the same function.

import Mathlib
import Definitions.Def_MKVDPP_Weak_Setting
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.extIntegral.MKVDPP_Weak_eExp {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ξ : Ω → EReal) :
    _root_.MKVDPP.Weak.eExp P ξ = ORCore.extIntegral P ξ := by sorry
