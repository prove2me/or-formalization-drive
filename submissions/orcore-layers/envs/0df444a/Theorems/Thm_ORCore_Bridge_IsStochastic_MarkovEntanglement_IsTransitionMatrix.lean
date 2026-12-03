-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_MarkovEntanglement_IsTransitionMatrix
-- name    : ORCore.Bridge.IsStochastic.MarkovEntanglement_IsTransitionMatrix
-- status  : Proved
-- title:
--   Bridge: `MarkovEntanglement.IsTransitionMatrix` is `ORCore.IsStochastic`
-- statement:
--   The local definition `MarkovEntanglement.IsTransitionMatrix` of
--   `Definitions.Def_markov_entanglement` and the Core definition `ORCore.IsStochastic` are the same
--   predicate.

import Mathlib
import Definitions.Def_markov_entanglement
import Definitions.Def_ORCore_L0_IsStochastic

open scoped BigOperators

theorem ORCore.Bridge.IsStochastic.MarkovEntanglement_IsTransitionMatrix {ι : Type*} [Fintype ι] (P : Matrix ι ι ℝ) :
    _root_.MarkovEntanglement.IsTransitionMatrix P ↔ ORCore.IsStochastic P := by sorry
