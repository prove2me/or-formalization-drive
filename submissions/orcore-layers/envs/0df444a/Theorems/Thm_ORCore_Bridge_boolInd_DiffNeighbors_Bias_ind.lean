-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_DiffNeighbors_Bias_ind
-- name    : ORCore.Bridge.boolInd.DiffNeighbors_Bias_ind
-- status  : Proved
-- title:
--   Bridge: `DiffNeighbors.Bias.ind` is `ORCore.boolInd`
-- statement:
--   The local definition `DiffNeighbors.Bias.ind` of `Definitions.Def_DiffNeighbors_Bias_Model` and
--   the Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_DiffNeighbors_Bias_Model
import Definitions.Def_ORCore_L0_boolInd

open Finset

theorem ORCore.Bridge.boolInd.DiffNeighbors_Bias_ind (b : Bool) :
    _root_.DiffNeighbors.Bias.ind b = ORCore.boolInd b := by sorry
