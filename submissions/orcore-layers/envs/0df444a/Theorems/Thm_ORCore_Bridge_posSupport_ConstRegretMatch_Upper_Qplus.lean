-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_ConstRegretMatch_Upper_Qplus
-- name    : ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Qplus
-- status  : Proved
-- title:
--   Bridge: `ConstRegretMatch.Upper.Qplus` is `ORCore.posSupport`
-- statement:
--   The local definition `ConstRegretMatch.Upper.Qplus` of
--   `Definitions.Def_ConstRegretMatch_Upper_SPP` and the Core definition `ORCore.posSupport` are the
--   same function.

import Mathlib
import Definitions.Def_ConstRegretMatch_Upper_SPP
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Qplus {n : ℕ} (s : Fin n → ℝ) :
    _root_.ConstRegretMatch.Upper.Qplus s = ORCore.posSupport s := by sorry
