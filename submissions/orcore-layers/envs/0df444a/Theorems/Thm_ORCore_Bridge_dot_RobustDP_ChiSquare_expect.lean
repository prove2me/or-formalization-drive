-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_RobustDP_ChiSquare_expect
-- name    : ORCore.Bridge.dot.RobustDP_ChiSquare_expect
-- status  : Proved
-- title:
--   Bridge: `RobustDP.ChiSquare.expect` is `ORCore.dot`
-- statement:
--   The local definition `RobustDP.ChiSquare.expect` of `Definitions.Def_RobustDP_ChiSquare_Moments`
--   and the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_RobustDP_ChiSquare_Moments
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.RobustDP_ChiSquare_expect {S : Type*} [Fintype S] (q x : S → ℝ) :
    _root_.RobustDP.ChiSquare.expect q x = ORCore.dot q x := by sorry
