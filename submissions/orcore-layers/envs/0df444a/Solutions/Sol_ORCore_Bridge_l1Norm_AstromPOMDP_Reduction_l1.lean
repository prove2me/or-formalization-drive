-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.AstromPOMDP_Reduction_l1

import Mathlib
import Definitions.Def_AstromPOMDP_Reduction_Belief
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {St : Type*} [Fintype St] [DecidableEq St] (z : St → ℝ) :
    _root_.AstromPOMDP.Reduction.l1 z = ORCore.l1Norm z :=
  rfl
