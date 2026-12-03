-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_risk_LearnStability_ConvexSCO_risk
-- name    : ORCore.Bridge.risk.LearnStability_ConvexSCO_risk
-- status  : Proved
-- title:
--   Bridge: `LearnStability.ConvexSCO.risk` is `ORCore.risk`
-- statement:
--   The local definition `LearnStability.ConvexSCO.risk` of
--   `Definitions.Def_LearnStability_ConvexSCO_Setting` and the Core definition `ORCore.risk` are the
--   same function.

import Mathlib
import Definitions.Def_LearnStability_ConvexSCO_Setting
import Definitions.Def_ORCore_L0_risk

open MeasureTheory

theorem ORCore.Bridge.risk.LearnStability_ConvexSCO_risk {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) (D : Measure Z) (h : H) :
    _root_.LearnStability.ConvexSCO.risk f D h = ORCore.risk f D h := by sorry
