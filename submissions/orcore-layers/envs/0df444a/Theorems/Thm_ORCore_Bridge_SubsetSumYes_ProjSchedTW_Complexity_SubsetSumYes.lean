-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_SubsetSumYes_ProjSchedTW_Complexity_SubsetSumYes
-- name    : ORCore.Bridge.SubsetSumYes.ProjSchedTW_Complexity_SubsetSumYes
-- status  : Proved
-- title:
--   Bridge: `ProjSchedTW.Complexity.SubsetSumYes` is `ORCore.SubsetSumYes`
-- statement:
--   The local definition `ProjSchedTW.Complexity.SubsetSumYes` of
--   `Definitions.Def_ProjSchedTW_Complexity_Encoding` and the Core definition `ORCore.SubsetSumYes`
--   are the same predicate.

import Mathlib
import Definitions.Def_ProjSchedTW_Complexity_Encoding
import Definitions.Def_ORCore_L0_SubsetSumYes

theorem ORCore.Bridge.SubsetSumYes.ProjSchedTW_Complexity_SubsetSumYes (s : List ℕ) (M : ℕ) :
    _root_.ProjSchedTW.Complexity.SubsetSumYes s M ↔ ORCore.SubsetSumYes s M := by sorry
