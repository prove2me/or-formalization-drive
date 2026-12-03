-- Prove2me | solution 1 for ORCore.Bridge.boolInd.OAI_MaxCutGames_Foundations_PCP_AssignmentTester_truth

import Mathlib
import Definitions.Def_OAIQ087A004
import Definitions.Def_ORCore_L0_boolInd

open scoped BigOperators
open Finset

theorem solution (b : Bool) :
    _root_.OAI.MaxCutGames.Foundations.PCP.AssignmentTester.truth b = ORCore.boolInd b :=
  rfl
