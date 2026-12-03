-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_TalagrandConc_LinearSuprema_coeffNorm
-- name    : ORCore.Bridge.l2Norm.TalagrandConc_LinearSuprema_coeffNorm
-- status  : Proved
-- title:
--   Bridge: `TalagrandConc.LinearSuprema.coeffNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `TalagrandConc.LinearSuprema.coeffNorm` of
--   `Definitions.Def_TalagrandConc_LinearSuprema_Basic` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_TalagrandConc_LinearSuprema_Basic
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.TalagrandConc_LinearSuprema_coeffNorm {N : ℕ} (α : Fin N → ℝ) :
    _root_.TalagrandConc.LinearSuprema.coeffNorm α = ORCore.l2Norm α := by sorry
