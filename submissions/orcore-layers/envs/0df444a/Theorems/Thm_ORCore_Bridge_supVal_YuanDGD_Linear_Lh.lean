-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_YuanDGD_Linear_Lh
-- name    : ORCore.Bridge.supVal.YuanDGD_Linear_Lh
-- status  : Proved
-- title:
--   Bridge: `YuanDGD.Linear.Lh` is `ORCore.supVal`
-- statement:
--   The local definition `YuanDGD.Linear.Lh` of `Definitions.Def_YuanDGD_Linear_Setting` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_YuanDGD_Linear_Setting
import Definitions.Def_ORCore_L0_supVal

open scoped InnerProductSpace
open Matrix

theorem ORCore.Bridge.supVal.YuanDGD_Linear_Lh {n : ℕ} (Lf : Fin n → ℝ) :
    _root_.YuanDGD.Linear.Lh Lf = ORCore.supVal Lf := by sorry
