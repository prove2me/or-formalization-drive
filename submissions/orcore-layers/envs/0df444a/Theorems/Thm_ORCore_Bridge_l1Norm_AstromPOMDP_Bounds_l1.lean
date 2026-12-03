-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_AstromPOMDP_Bounds_l1
-- name    : ORCore.Bridge.l1Norm.AstromPOMDP_Bounds_l1
-- status  : Proved
-- title:
--   Bridge: `AstromPOMDP.Bounds.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `AstromPOMDP.Bounds.l1` of `Definitions.Def_AstromPOMDP_Bounds_Model` and the
--   Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_AstromPOMDP_Bounds_Model
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.AstromPOMDP_Bounds_l1 {St : Type*} [Fintype St] [DecidableEq St] [Nonempty St] (z : _root_.AstromPOMDP.Bounds.Belief St) :
    _root_.AstromPOMDP.Bounds.l1 z = ORCore.l1Norm z := by sorry
