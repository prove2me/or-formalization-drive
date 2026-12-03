-- Prove2me | solution 1 for ORCore.Bridge.extIntegral.MKVDPP_BStrong_eExp

import Mathlib
import Definitions.Def_MKVDPP_BStrong_Setting
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory ProbabilityTheory Filter Classical
open scoped ENNReal NNReal Topology BigOperators

theorem solution {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ξ : Ω → EReal) :
    _root_.MKVDPP.BStrong.eExp P ξ = ORCore.extIntegral P ξ :=
  rfl
