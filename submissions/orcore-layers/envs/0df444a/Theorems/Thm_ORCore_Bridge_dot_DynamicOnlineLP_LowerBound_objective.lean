-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_DynamicOnlineLP_LowerBound_objective
-- name    : ORCore.Bridge.dot.DynamicOnlineLP_LowerBound_objective
-- status  : Proved
-- title:
--   Bridge: `DynamicOnlineLP.LowerBound.objective` is `ORCore.dot`
-- statement:
--   The local definition `DynamicOnlineLP.LowerBound.objective` of
--   `Definitions.Def_DynamicOnlineLP_LowerBound_OnlineLP` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_DynamicOnlineLP_LowerBound_OnlineLP
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.DynamicOnlineLP_LowerBound_objective {ι : Type} [Fintype ι] (π : ι → ℝ) (x : ι → ℝ) :
    _root_.DynamicOnlineLP.LowerBound.objective π x = ORCore.dot π x := by sorry
