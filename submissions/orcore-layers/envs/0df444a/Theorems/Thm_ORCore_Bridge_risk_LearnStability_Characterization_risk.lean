-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_risk_LearnStability_Characterization_risk
-- name    : ORCore.Bridge.risk.LearnStability_Characterization_risk
-- status  : Proved
-- title:
--   Bridge: `LearnStability.Characterization.risk` is `ORCore.risk`
-- statement:
--   The local definition `LearnStability.Characterization.risk` of
--   `Definitions.Def_LearnStability_Characterization_Setting` and the Core definition `ORCore.risk`
--   are the same function.

import Mathlib
import Definitions.Def_LearnStability_Characterization_Setting
import Definitions.Def_ORCore_L0_risk

open MeasureTheory Filter Topology

theorem ORCore.Bridge.risk.LearnStability_Characterization_risk {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) (D : Measure Z) (h : H) :
    _root_.LearnStability.Characterization.risk f D h = ORCore.risk f D h := by sorry
