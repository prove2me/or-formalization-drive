-- Prove2me | solution 1 for ORCore.Bridge.partialSum.FoundationsML_OnlineLearning_RWMExpertCumulativeLoss

import Mathlib
import Definitions.Def_FoundationsML_OnlineLearning_RWMExpertCumulativeLoss
import Definitions.Def_ORCore_L0_partialSum

theorem solution (N : ℕ) (l : ℕ → Fin N → ℝ) (T : ℕ) (i : Fin N) :
    _root_.FoundationsML.OnlineLearning.RWMExpertCumulativeLoss N l T i = ORCore.partialSum l T i :=
  rfl
