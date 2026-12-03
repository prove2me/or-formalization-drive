-- Prove2me | solution 1 for ORCore.Bridge.boolInd.OAI_BinPackingGames_Foundations_PCP_AssignmentTester_truth

import Mathlib
import Definitions.Def_OAIQ082C002
import Definitions.Def_ORCore_L0_boolInd

open scoped BigOperators
open Finset

theorem solution (b : Bool) :
    _root_.OAI.BinPackingGames.Foundations.PCP.AssignmentTester.truth b = ORCore.boolInd b :=
  rfl
