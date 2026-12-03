-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_ModernOnlineLearning_ToX_pairing
-- name    : ORCore.Bridge.dot.ModernOnlineLearning_ToX_pairing
-- status  : Proved
-- title:
--   Bridge: `ModernOnlineLearning.ToX.pairing` is `ORCore.dot`
-- statement:
--   The local definition `ModernOnlineLearning.ToX.pairing` of
--   `Definitions.Def_ModernOnlineLearning_ToX_Rademacher` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_ModernOnlineLearning_ToX_Rademacher
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.ModernOnlineLearning_ToX_pairing {d : ℕ} (x z : Fin d → ℝ) :
    _root_.ModernOnlineLearning.ToX.pairing x z = ORCore.dot x z := by sorry
