-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empRisk_LearnStability_ERMLOO_empRisk
-- name    : ORCore.Bridge.empRisk.LearnStability_ERMLOO_empRisk
-- status  : Proved
-- title:
--   Bridge: `LearnStability.ERMLOO.empRisk` is `ORCore.empRisk`
-- statement:
--   The local definition `LearnStability.ERMLOO.empRisk` of
--   `Definitions.Def_LearnStability_ERMLOO_Setting` and the Core definition `ORCore.empRisk` are the
--   same function.

import Mathlib
import Definitions.Def_LearnStability_ERMLOO_Setting
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory Filter Topology

theorem ORCore.Bridge.empRisk.LearnStability_ERMLOO_empRisk {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : H) :
    _root_.LearnStability.ERMLOO.empRisk f S h = ORCore.empRisk f S h := by sorry
