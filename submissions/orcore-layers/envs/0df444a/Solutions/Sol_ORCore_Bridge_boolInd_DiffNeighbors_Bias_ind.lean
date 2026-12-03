-- Prove2me | solution 1 for ORCore.Bridge.boolInd.DiffNeighbors_Bias_ind

import Mathlib
import Definitions.Def_DiffNeighbors_Bias_Model
import Definitions.Def_ORCore_L0_boolInd

open Finset

theorem solution (b : Bool) :
    _root_.DiffNeighbors.Bias.ind b = ORCore.boolInd b :=
  rfl
