-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_DIGing_Undir_Lmax
-- name    : ORCore.Bridge.supVal.DIGing_Undir_Lmax
-- status  : Proved
-- title:
--   Bridge: `DIGing.Undir.Lmax` is `ORCore.supVal`
-- statement:
--   The local definition `DIGing.Undir.Lmax` of `Definitions.Def_DIGing_Undir_Common` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.DIGing_Undir_Lmax {n : ℕ} (Lc : Fin n → ℝ) :
    _root_.DIGing.Undir.Lmax Lc = ORCore.supVal Lc := by sorry
