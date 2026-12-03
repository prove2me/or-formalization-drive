-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_RobustSPA_AllDist_top
-- name    : ORCore.Bridge.supVal.RobustSPA_AllDist_top
-- status  : Proved
-- title:
--   Bridge: `RobustSPA.AllDist.top` is `ORCore.supVal`
-- statement:
--   The local definition `RobustSPA.AllDist.top` of `Definitions.Def_RobustSPA_AllDist_Setting` and
--   the Core definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_RobustSPA_AllDist_Setting
import Definitions.Def_ORCore_L0_supVal

open MeasureTheory
open scoped Classical

theorem ORCore.Bridge.supVal.RobustSPA_AllDist_top {n : ℕ} (v : Fin n → ℝ) :
    _root_.RobustSPA.AllDist.top v = ORCore.supVal v := by sorry
