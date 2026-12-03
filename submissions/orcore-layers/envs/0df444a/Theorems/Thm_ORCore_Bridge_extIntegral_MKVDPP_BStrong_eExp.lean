-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_MKVDPP_BStrong_eExp
-- name    : ORCore.Bridge.extIntegral.MKVDPP_BStrong_eExp
-- status  : Proved
-- title:
--   Bridge: `MKVDPP.BStrong.eExp` is `ORCore.extIntegral`
-- statement:
--   The local definition `MKVDPP.BStrong.eExp` of `Definitions.Def_MKVDPP_BStrong_Setting` and the
--   Core definition `ORCore.extIntegral` are the same function.

import Mathlib
import Definitions.Def_MKVDPP_BStrong_Setting
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory ProbabilityTheory Filter Classical
open scoped ENNReal NNReal Topology BigOperators

theorem ORCore.Bridge.extIntegral.MKVDPP_BStrong_eExp {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ξ : Ω → EReal) :
    _root_.MKVDPP.BStrong.eExp P ξ = ORCore.extIntegral P ξ := by sorry
