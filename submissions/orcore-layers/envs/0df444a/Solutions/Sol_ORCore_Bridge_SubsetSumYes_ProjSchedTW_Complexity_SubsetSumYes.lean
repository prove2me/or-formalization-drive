-- Prove2me | solution 1 for ORCore.Bridge.SubsetSumYes.ProjSchedTW_Complexity_SubsetSumYes

import Mathlib
import Definitions.Def_ProjSchedTW_Complexity_Encoding
import Definitions.Def_ORCore_L0_SubsetSumYes

theorem solution (s : List ℕ) (M : ℕ) :
    _root_.ProjSchedTW.Complexity.SubsetSumYes s M ↔ ORCore.SubsetSumYes s M :=
  Iff.rfl
