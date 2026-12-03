-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.FiniteTD_Markov_IsStochastic

import Mathlib
import Definitions.Def_FiniteTD_Markov_Chain
import Definitions.Def_ORCore_L0_IsStochastic

theorem solution {S : Type} [Fintype S] (P : S → S → ℝ) :
    _root_.FiniteTD.Markov.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
