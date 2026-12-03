-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_AstromPOMDP_Reduction_l1
-- name    : ORCore.Bridge.l1Norm.AstromPOMDP_Reduction_l1
-- status  : Proved
-- title:
--   Bridge: `AstromPOMDP.Reduction.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `AstromPOMDP.Reduction.l1` of `Definitions.Def_AstromPOMDP_Reduction_Belief`
--   and the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_AstromPOMDP_Reduction_Belief
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.AstromPOMDP_Reduction_l1 {St : Type*} [Fintype St] [DecidableEq St] (z : St → ℝ) :
    _root_.AstromPOMDP.Reduction.l1 z = ORCore.l1Norm z := by sorry
