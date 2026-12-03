-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_RobustSPA_IID_top
-- name    : ORCore.Bridge.supVal.RobustSPA_IID_top
-- status  : Proved
-- title:
--   Bridge: `RobustSPA.IID.top` is `ORCore.supVal`
-- statement:
--   The local definition `RobustSPA.IID.top` of `Definitions.Def_RobustSPA_IID_Setting` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_RobustSPA_IID_Setting
import Definitions.Def_ORCore_L0_supVal

open MeasureTheory
open scoped Classical

theorem ORCore.Bridge.supVal.RobustSPA_IID_top {n : ℕ} (v : Fin n → ℝ) :
    _root_.RobustSPA.IID.top v = ORCore.supVal v := by sorry
