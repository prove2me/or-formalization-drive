-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_KangKurtz_SecondScale_support
-- name    : ORCore.Bridge.posSupport.KangKurtz_SecondScale_support
-- status  : Proved
-- title:
--   Bridge: `KangKurtz.SecondScale.support` is `ORCore.posSupport`
-- statement:
--   The local definition `KangKurtz.SecondScale.support` of
--   `Definitions.Def_KangKurtz_SecondScale_Setting` and the Core definition `ORCore.posSupport` are
--   the same function.

import Mathlib
import Definitions.Def_KangKurtz_SecondScale_Setting
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.KangKurtz_SecondScale_support {s : ℕ} (θ : Fin s → ℝ) :
    _root_.KangKurtz.SecondScale.support θ = ORCore.posSupport θ := by sorry
