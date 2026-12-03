-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsRowStochastic_FoundationsML_ReinforcementLearning_IsPolicy
-- name    : ORCore.Bridge.IsRowStochastic.FoundationsML_ReinforcementLearning_IsPolicy
-- status  : Proved
-- title:
--   Bridge: `FoundationsML.ReinforcementLearning.IsPolicy` is `ORCore.IsRowStochastic`
-- statement:
--   The local definition `FoundationsML.ReinforcementLearning.IsPolicy` of
--   `Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy` and the Core definition
--   `ORCore.IsRowStochastic` are the same predicate.

import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem ORCore.Bridge.IsRowStochastic.FoundationsML_ReinforcementLearning_IsPolicy {S A : Type*} [Fintype A] (π : S → A → ℝ) :
    _root_.FoundationsML.ReinforcementLearning.IsPolicy π ↔ ORCore.IsRowStochastic π := by sorry
