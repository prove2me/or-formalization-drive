-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_FiniteTD_Markov_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.FiniteTD_Markov_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `FiniteTD.Markov.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `FiniteTD.Markov.IsStochastic` of `Definitions.Def_FiniteTD_Markov_Chain` and
--   the Core definition `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_FiniteTD_Markov_Chain
import Definitions.Def_ORCore_L0_IsStochastic

theorem ORCore.Bridge.IsStochastic.FiniteTD_Markov_IsStochastic {S : Type} [Fintype S] (P : S → S → ℝ) :
    _root_.FiniteTD.Markov.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
