-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.MarkovEntanglement_IsTransitionMatrix

import Mathlib
import Definitions.Def_markov_entanglement
import Definitions.Def_ORCore_L0_IsStochastic

open scoped BigOperators

theorem solution {ι : Type*} [Fintype ι] (P : Matrix ι ι ℝ) :
    _root_.MarkovEntanglement.IsTransitionMatrix P ↔ ORCore.IsStochastic P :=
  Iff.rfl
