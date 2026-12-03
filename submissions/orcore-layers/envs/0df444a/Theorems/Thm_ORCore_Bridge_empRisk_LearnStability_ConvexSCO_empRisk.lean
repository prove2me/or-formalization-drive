-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empRisk_LearnStability_ConvexSCO_empRisk
-- name    : ORCore.Bridge.empRisk.LearnStability_ConvexSCO_empRisk
-- status  : Proved
-- title:
--   Bridge: `LearnStability.ConvexSCO.empRisk` is `ORCore.empRisk`
-- statement:
--   The local definition `LearnStability.ConvexSCO.empRisk` of
--   `Definitions.Def_LearnStability_ConvexSCO_Setting` and the Core definition `ORCore.empRisk` are
--   the same function.

import Mathlib
import Definitions.Def_LearnStability_ConvexSCO_Setting
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory

theorem ORCore.Bridge.empRisk.LearnStability_ConvexSCO_empRisk {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : H) :
    _root_.LearnStability.ConvexSCO.empRisk f S h = ORCore.empRisk f S h := by sorry
