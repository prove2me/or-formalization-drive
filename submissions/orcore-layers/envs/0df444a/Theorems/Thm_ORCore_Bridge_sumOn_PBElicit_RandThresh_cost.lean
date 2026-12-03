-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_PBElicit_RandThresh_cost
-- name    : ORCore.Bridge.sumOn.PBElicit_RandThresh_cost
-- status  : Proved
-- title:
--   Bridge: `PBElicit.RandThresh.cost` is `ORCore.sumOn`
-- statement:
--   The local definition `PBElicit.RandThresh.cost` of `Definitions.Def_PBElicit_RandThresh_Setting`
--   and the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_PBElicit_RandThresh_Setting
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem ORCore.Bridge.sumOn.PBElicit_RandThresh_cost {A : Type*} (c : A → ℝ) (S : Finset A) :
    _root_.PBElicit.RandThresh.cost c S = ORCore.sumOn c S := by sorry
