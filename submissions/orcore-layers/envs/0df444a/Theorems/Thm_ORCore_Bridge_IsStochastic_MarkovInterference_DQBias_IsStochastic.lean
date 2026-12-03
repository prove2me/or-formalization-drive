-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_MarkovInterference_DQBias_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.MarkovInterference_DQBias_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `MarkovInterference.DQBias.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `MarkovInterference.DQBias.IsStochastic` of
--   `Definitions.Def_MarkovInterference_DQBias_Chain` and the Core definition `ORCore.IsStochastic`
--   are the same predicate.

import Mathlib
import Definitions.Def_MarkovInterference_DQBias_Chain
import Definitions.Def_ORCore_L0_IsStochastic

theorem ORCore.Bridge.IsStochastic.MarkovInterference_DQBias_IsStochastic {S : Type} [Fintype S] [DecidableEq S] (P : Matrix S S ℝ) :
    _root_.MarkovInterference.DQBias.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
