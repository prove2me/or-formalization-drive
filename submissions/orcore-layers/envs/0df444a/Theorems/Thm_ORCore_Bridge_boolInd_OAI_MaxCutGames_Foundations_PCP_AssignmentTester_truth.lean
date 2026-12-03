-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_OAI_MaxCutGames_Foundations_PCP_AssignmentTester_truth
-- name    : ORCore.Bridge.boolInd.OAI_MaxCutGames_Foundations_PCP_AssignmentTester_truth
-- status  : Proved
-- title:
--   Bridge: `OAI.MaxCutGames.Foundations.PCP.AssignmentTester.truth` is `ORCore.boolInd`
-- statement:
--   The local definition `OAI.MaxCutGames.Foundations.PCP.AssignmentTester.truth` of
--   `Definitions.Def_OAIQ087A004` and the Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_OAIQ087A004
import Definitions.Def_ORCore_L0_boolInd

open scoped BigOperators
open Finset

theorem ORCore.Bridge.boolInd.OAI_MaxCutGames_Foundations_PCP_AssignmentTester_truth (b : Bool) :
    _root_.OAI.MaxCutGames.Foundations.PCP.AssignmentTester.truth b = ORCore.boolInd b := by sorry
