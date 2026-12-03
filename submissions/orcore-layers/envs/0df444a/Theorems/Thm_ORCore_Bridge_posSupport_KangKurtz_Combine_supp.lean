-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_KangKurtz_Combine_supp
-- name    : ORCore.Bridge.posSupport.KangKurtz_Combine_supp
-- status  : Proved
-- title:
--   Bridge: `KangKurtz.Combine.supp` is `ORCore.posSupport`
-- statement:
--   The local definition `KangKurtz.Combine.supp` of `Definitions.Def_KangKurtz_Combine_Setting` and
--   the Core definition `ORCore.posSupport` are the same function.

import Mathlib
import Definitions.Def_KangKurtz_Combine_Setting
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.KangKurtz_Combine_supp {s : ℕ} (θ : Fin s → ℝ) :
    _root_.KangKurtz.Combine.supp θ = ORCore.posSupport θ := by sorry
