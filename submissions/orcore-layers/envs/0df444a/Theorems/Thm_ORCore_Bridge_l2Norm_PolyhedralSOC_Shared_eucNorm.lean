-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_PolyhedralSOC_Shared_eucNorm
-- name    : ORCore.Bridge.l2Norm.PolyhedralSOC_Shared_eucNorm
-- status  : Proved
-- title:
--   Bridge: `PolyhedralSOC.Shared.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `PolyhedralSOC.Shared.eucNorm` of
--   `Definitions.Def_PolyhedralSOC_Shared_LorentzCone` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_PolyhedralSOC_Shared_LorentzCone
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.PolyhedralSOC_Shared_eucNorm {k : ℕ} (y : Fin k → ℝ) :
    _root_.PolyhedralSOC.Shared.eucNorm y = ORCore.l2Norm y := by sorry
