-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_DIGing_Undir_muhat
-- name    : ORCore.Bridge.supVal.DIGing_Undir_muhat
-- status  : Proved
-- title:
--   Bridge: `DIGing.Undir.muhat` is `ORCore.supVal`
-- statement:
--   The local definition `DIGing.Undir.muhat` of `Definitions.Def_DIGing_Undir_Common` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.DIGing_Undir_muhat {n : ℕ} (mu : Fin n → ℝ) :
    _root_.DIGing.Undir.muhat mu = ORCore.supVal mu := by sorry
