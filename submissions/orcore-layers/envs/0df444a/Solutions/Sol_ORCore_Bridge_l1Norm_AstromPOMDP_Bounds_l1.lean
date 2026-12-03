-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.AstromPOMDP_Bounds_l1

import Mathlib
import Definitions.Def_AstromPOMDP_Bounds_Model
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {St : Type*} [Fintype St] [DecidableEq St] [Nonempty St] (z : _root_.AstromPOMDP.Bounds.Belief St) :
    _root_.AstromPOMDP.Bounds.l1 z = ORCore.l1Norm z :=
  rfl
