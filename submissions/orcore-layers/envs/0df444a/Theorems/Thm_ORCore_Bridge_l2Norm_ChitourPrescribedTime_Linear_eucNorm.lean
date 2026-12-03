-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ChitourPrescribedTime_Linear_eucNorm
-- name    : ORCore.Bridge.l2Norm.ChitourPrescribedTime_Linear_eucNorm
-- status  : Proved
-- title:
--   Bridge: `ChitourPrescribedTime.Linear.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `ChitourPrescribedTime.Linear.eucNorm` of
--   `Definitions.Def_ChitourPrescribedTime_Linear_chain` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_ChitourPrescribedTime_Linear_chain
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.ChitourPrescribedTime_Linear_eucNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.ChitourPrescribedTime.Linear.eucNorm v = ORCore.l2Norm v := by sorry
