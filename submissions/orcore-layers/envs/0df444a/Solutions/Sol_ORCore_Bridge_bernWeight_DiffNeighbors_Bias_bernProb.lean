-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.DiffNeighbors_Bias_bernProb

import Mathlib
import Definitions.Def_DiffNeighbors_Bias_Model
import Definitions.Def_ORCore_L0_bernWeight

open Finset

theorem solution (p : ℝ) (a : Bool) :
    _root_.DiffNeighbors.Bias.bernProb p a = ORCore.bernWeight p a :=
  rfl
