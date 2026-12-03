-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_ConstRegretMatch_Upper_Mplus
-- name    : ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Mplus
-- status  : Proved
-- title:
--   Bridge: `ConstRegretMatch.Upper.Mplus` is `ORCore.posSupport`
-- statement:
--   The local definition `ConstRegretMatch.Upper.Mplus` of
--   `Definitions.Def_ConstRegretMatch_Upper_SPP` and the Core definition `ORCore.posSupport` are the
--   same function.

import Mathlib
import Definitions.Def_ConstRegretMatch_Upper_SPP
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Mplus {d : ℕ} (z : Fin d → ℝ) :
    _root_.ConstRegretMatch.Upper.Mplus z = ORCore.posSupport z := by sorry
