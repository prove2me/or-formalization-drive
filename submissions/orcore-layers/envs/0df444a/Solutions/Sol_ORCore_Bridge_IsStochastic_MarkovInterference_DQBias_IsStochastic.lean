-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.MarkovInterference_DQBias_IsStochastic

import Mathlib
import Definitions.Def_MarkovInterference_DQBias_Chain
import Definitions.Def_ORCore_L0_IsStochastic

theorem solution {S : Type} [Fintype S] [DecidableEq S] (P : Matrix S S ℝ) :
    _root_.MarkovInterference.DQBias.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
