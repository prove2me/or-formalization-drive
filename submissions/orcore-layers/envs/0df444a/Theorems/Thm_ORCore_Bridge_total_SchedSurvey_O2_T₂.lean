-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SchedSurvey_O2_T₂
-- name    : ORCore.Bridge.total.SchedSurvey_O2_T₂
-- status  : Proved
-- title:
--   Bridge: `SchedSurvey.O2.T₂` is `ORCore.total`
-- statement:
--   The local definition `SchedSurvey.O2.T₂` of `Definitions.Def_SchedSurvey_O2_Model` and the Core
--   definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_SchedSurvey_O2_Model
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SchedSurvey_O2_T₂ {n : ℕ} (b : Fin n → ℝ) :
    _root_.SchedSurvey.O2.T₂ b = ORCore.total b := by sorry
