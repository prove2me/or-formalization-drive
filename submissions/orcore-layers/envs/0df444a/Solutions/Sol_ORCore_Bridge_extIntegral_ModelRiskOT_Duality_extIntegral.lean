-- Prove2me | solution 1 for ORCore.Bridge.extIntegral.ModelRiskOT_Duality_extIntegral

import Mathlib
import Definitions.Def_ModelRiskOT_Duality_extIntegral
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (ν : Measure X) (φ : X → EReal) :
    _root_.ModelRiskOT.Duality.extIntegral ν φ = ORCore.extIntegral ν φ :=
  rfl
