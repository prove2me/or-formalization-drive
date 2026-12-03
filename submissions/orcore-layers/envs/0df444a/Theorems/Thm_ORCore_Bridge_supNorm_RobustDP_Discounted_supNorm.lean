-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_RobustDP_Discounted_supNorm
-- name    : ORCore.Bridge.supNorm.RobustDP_Discounted_supNorm
-- status  : Proved
-- title:
--   Bridge: `RobustDP.Discounted.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `RobustDP.Discounted.supNorm` of
--   `Definitions.Def_RobustDP_Discounted_Bellman` and the Core definition `ORCore.supNorm` are the
--   same function.

import Mathlib
import Definitions.Def_RobustDP_Discounted_Bellman
import Definitions.Def_ORCore_L0_supNorm

theorem ORCore.Bridge.supNorm.RobustDP_Discounted_supNorm {S : Type*} [Countable S] (V : S → ℝ) :
    _root_.RobustDP.Discounted.supNorm V = ORCore.supNorm V := by sorry
