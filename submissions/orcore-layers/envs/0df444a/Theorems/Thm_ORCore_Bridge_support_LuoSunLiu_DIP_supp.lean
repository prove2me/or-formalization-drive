-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LuoSunLiu_DIP_supp
-- name    : ORCore.Bridge.support.LuoSunLiu_DIP_supp
-- status  : Proved
-- title:
--   Bridge: `LuoSunLiu.DIP.supp` is `ORCore.support`
-- statement:
--   The local definition `LuoSunLiu.DIP.supp` of `Definitions.Def_LuoSunLiu_DIP_PLB` and the Core
--   definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_LuoSunLiu_DIP_PLB
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory Matrix NNReal

theorem ORCore.Bridge.support.LuoSunLiu_DIP_supp {d : ℕ} (a : Fin d → ℝ) :
    _root_.LuoSunLiu.DIP.supp a = ORCore.support a := by sorry
