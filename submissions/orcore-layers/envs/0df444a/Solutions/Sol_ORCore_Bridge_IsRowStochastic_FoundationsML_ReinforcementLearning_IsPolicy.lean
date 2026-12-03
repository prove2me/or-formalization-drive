-- Prove2me | solution 1 for ORCore.Bridge.IsRowStochastic.FoundationsML_ReinforcementLearning_IsPolicy

import Mathlib
import Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem solution {S A : Type*} [Fintype A] (π : S → A → ℝ) :
    _root_.FoundationsML.ReinforcementLearning.IsPolicy π ↔ ORCore.IsRowStochastic π :=
  Iff.rfl
