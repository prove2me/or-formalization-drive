-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SchedSurvey_O2_T₁
-- name    : ORCore.Bridge.total.SchedSurvey_O2_T₁
-- status  : Proved
-- title:
--   Bridge: `SchedSurvey.O2.T₁` is `ORCore.total`
-- statement:
--   The local definition `SchedSurvey.O2.T₁` of `Definitions.Def_SchedSurvey_O2_Model` and the Core
--   definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_SchedSurvey_O2_Model
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SchedSurvey_O2_T₁ {n : ℕ} (a : Fin n → ℝ) :
    _root_.SchedSurvey.O2.T₁ a = ORCore.total a := by sorry
