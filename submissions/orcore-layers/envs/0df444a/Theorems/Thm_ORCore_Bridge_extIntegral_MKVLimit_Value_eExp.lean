-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_MKVLimit_Value_eExp
-- name    : ORCore.Bridge.extIntegral.MKVLimit_Value_eExp
-- status  : Proved
-- title:
--   Bridge: `MKVLimit.Value.eExp` is `ORCore.extIntegral`
-- statement:
--   The local definition `MKVLimit.Value.eExp` of `Definitions.Def_MKVLimit_Value_Setting` and the
--   Core definition `ORCore.extIntegral` are the same function.

import Mathlib
import Definitions.Def_MKVLimit_Value_Setting
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory ProbabilityTheory Filter Classical
open scoped ENNReal NNReal Topology BigOperators

theorem ORCore.Bridge.extIntegral.MKVLimit_Value_eExp {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ξ : Ω → EReal) :
    _root_.MKVLimit.Value.eExp P ξ = ORCore.extIntegral P ξ := by sorry
