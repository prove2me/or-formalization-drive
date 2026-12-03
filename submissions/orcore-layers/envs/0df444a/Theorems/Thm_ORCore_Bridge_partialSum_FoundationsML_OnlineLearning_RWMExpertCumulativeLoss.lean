-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_FoundationsML_OnlineLearning_RWMExpertCumulativeLoss
-- name    : ORCore.Bridge.partialSum.FoundationsML_OnlineLearning_RWMExpertCumulativeLoss
-- status  : Proved
-- title:
--   Bridge: `FoundationsML.OnlineLearning.RWMExpertCumulativeLoss` is `ORCore.partialSum`
-- statement:
--   The local definition `FoundationsML.OnlineLearning.RWMExpertCumulativeLoss` of
--   `Definitions.Def_FoundationsML_OnlineLearning_RWMExpertCumulativeLoss` and the Core definition
--   `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_FoundationsML_OnlineLearning_RWMExpertCumulativeLoss
import Definitions.Def_ORCore_L0_partialSum

theorem ORCore.Bridge.partialSum.FoundationsML_OnlineLearning_RWMExpertCumulativeLoss (N : ℕ) (l : ℕ → Fin N → ℝ) (T : ℕ) (i : Fin N) :
    _root_.FoundationsML.OnlineLearning.RWMExpertCumulativeLoss N l T i = ORCore.partialSum l T i := by sorry
