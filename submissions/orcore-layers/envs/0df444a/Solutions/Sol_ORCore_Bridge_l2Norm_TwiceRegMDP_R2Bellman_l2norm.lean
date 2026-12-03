-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.TwiceRegMDP_R2Bellman_l2norm

import Mathlib
import Definitions.Def_TwiceRegMDP_R2Bellman_MDP
import Definitions.Def_ORCore_L0_l2Norm

open Finset

theorem solution {Z : Type} [Fintype Z] (a : Z → ℝ) :
    _root_.TwiceRegMDP.R2Bellman.l2norm a = ORCore.l2Norm a :=
  rfl
