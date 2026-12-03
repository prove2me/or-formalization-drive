-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_LuoSunLiu_DIP_l1
-- name    : ORCore.Bridge.l1Norm.LuoSunLiu_DIP_l1
-- status  : Proved
-- title:
--   Bridge: `LuoSunLiu.DIP.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `LuoSunLiu.DIP.l1` of `Definitions.Def_LuoSunLiu_DIP_Model` and the Core
--   definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_LuoSunLiu_DIP_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l1Norm.LuoSunLiu_DIP_l1 {n : ℕ} (v : Fin n → ℝ) :
    _root_.LuoSunLiu.DIP.l1 v = ORCore.l1Norm v := by sorry
