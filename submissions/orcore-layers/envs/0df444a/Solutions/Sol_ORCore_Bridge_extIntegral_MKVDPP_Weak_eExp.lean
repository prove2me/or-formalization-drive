-- Prove2me | solution 1 for ORCore.Bridge.extIntegral.MKVDPP_Weak_eExp

import Mathlib
import Definitions.Def_MKVDPP_Weak_Setting
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (ξ : Ω → EReal) :
    _root_.MKVDPP.Weak.eExp P ξ = ORCore.extIntegral P ξ :=
  rfl
