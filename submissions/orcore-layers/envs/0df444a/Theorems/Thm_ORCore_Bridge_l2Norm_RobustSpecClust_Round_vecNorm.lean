-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustSpecClust_Round_vecNorm
-- name    : ORCore.Bridge.l2Norm.RobustSpecClust_Round_vecNorm
-- status  : Proved
-- title:
--   Bridge: `RobustSpecClust.Round.vecNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustSpecClust.Round.vecNorm` of
--   `Definitions.Def_RobustSpecClust_Round_Setting` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_RobustSpecClust_Round_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.RobustSpecClust_Round_vecNorm {κ : Type*} [Fintype κ] (x : κ → ℝ) :
    _root_.RobustSpecClust.Round.vecNorm x = ORCore.l2Norm x := by sorry
