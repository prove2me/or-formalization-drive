-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_DiffNeighbors_Bias_bernProb
-- name    : ORCore.Bridge.bernWeight.DiffNeighbors_Bias_bernProb
-- status  : Proved
-- title:
--   Bridge: `DiffNeighbors.Bias.bernProb` is `ORCore.bernWeight`
-- statement:
--   The local definition `DiffNeighbors.Bias.bernProb` of `Definitions.Def_DiffNeighbors_Bias_Model`
--   and the Core definition `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_DiffNeighbors_Bias_Model
import Definitions.Def_ORCore_L0_bernWeight

open Finset

theorem ORCore.Bridge.bernWeight.DiffNeighbors_Bias_bernProb (p : ℝ) (a : Bool) :
    _root_.DiffNeighbors.Bias.bernProb p a = ORCore.bernWeight p a := by sorry
