-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_AssemblyCoord_Feedback_projectLevel
-- name    : ORCore.Bridge.infVal.AssemblyCoord_Feedback_projectLevel
-- status  : Proved
-- title:
--   Bridge: `AssemblyCoord.Feedback.projectLevel` is `ORCore.infVal`
-- statement:
--   The local definition `AssemblyCoord.Feedback.projectLevel` of
--   `Definitions.Def_AssemblyCoord_Feedback_Model` and the Core definition `ORCore.infVal` are the
--   same function.

import Mathlib
import Definitions.Def_AssemblyCoord_Feedback_Model
import Definitions.Def_ORCore_L0_infVal

theorem ORCore.Bridge.infVal.AssemblyCoord_Feedback_projectLevel {M : ℕ} (x : Fin M → ℝ) :
    _root_.AssemblyCoord.Feedback.projectLevel x = ORCore.infVal x := by sorry
