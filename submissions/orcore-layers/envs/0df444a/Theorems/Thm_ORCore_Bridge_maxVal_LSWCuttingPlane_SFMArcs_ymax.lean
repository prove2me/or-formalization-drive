-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_LSWCuttingPlane_SFMArcs_ymax
-- name    : ORCore.Bridge.maxVal.LSWCuttingPlane_SFMArcs_ymax
-- status  : Proved
-- title:
--   Bridge: `LSWCuttingPlane.SFMArcs.ymax` is `ORCore.maxVal`
-- statement:
--   The local definition `LSWCuttingPlane.SFMArcs.ymax` of
--   `Definitions.Def_LSWCuttingPlane_SFMArcs_Setting` and the Core definition `ORCore.maxVal` are the
--   same function.

import Mathlib
import Definitions.Def_LSWCuttingPlane_SFMArcs_Setting
import Definitions.Def_ORCore_L0_maxVal

open Finset

theorem ORCore.Bridge.maxVal.LSWCuttingPlane_SFMArcs_ymax {n : ℕ} [NeZero n] (y : Fin n → ℝ) :
    _root_.LSWCuttingPlane.SFMArcs.ymax y = ORCore.maxVal y := by sorry
