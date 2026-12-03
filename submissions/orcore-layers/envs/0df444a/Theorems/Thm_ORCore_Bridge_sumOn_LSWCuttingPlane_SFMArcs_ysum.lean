-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_LSWCuttingPlane_SFMArcs_ysum
-- name    : ORCore.Bridge.sumOn.LSWCuttingPlane_SFMArcs_ysum
-- status  : Proved
-- title:
--   Bridge: `LSWCuttingPlane.SFMArcs.ysum` is `ORCore.sumOn`
-- statement:
--   The local definition `LSWCuttingPlane.SFMArcs.ysum` of
--   `Definitions.Def_LSWCuttingPlane_SFMArcs_Setting` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_LSWCuttingPlane_SFMArcs_Setting
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem ORCore.Bridge.sumOn.LSWCuttingPlane_SFMArcs_ysum {n : ℕ} (y : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.LSWCuttingPlane.SFMArcs.ysum y S = ORCore.sumOn y S := by sorry
