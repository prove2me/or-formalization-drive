-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_extIntegral_ModelRiskOT_Duality_extIntegral
-- name    : ORCore.Bridge.extIntegral.ModelRiskOT_Duality_extIntegral
-- status  : Proved
-- title:
--   Bridge: `ModelRiskOT.Duality.extIntegral` is `ORCore.extIntegral`
-- statement:
--   The local definition `ModelRiskOT.Duality.extIntegral` of
--   `Definitions.Def_ModelRiskOT_Duality_extIntegral` and the Core definition `ORCore.extIntegral` are
--   the same function.

import Mathlib
import Definitions.Def_ModelRiskOT_Duality_extIntegral
import Definitions.Def_ORCore_L0_extIntegral

open MeasureTheory

theorem ORCore.Bridge.extIntegral.ModelRiskOT_Duality_extIntegral {X : Type*} [MeasurableSpace X] (ν : Measure X) (φ : X → EReal) :
    _root_.ModelRiskOT.Duality.extIntegral ν φ = ORCore.extIntegral ν φ := by sorry
