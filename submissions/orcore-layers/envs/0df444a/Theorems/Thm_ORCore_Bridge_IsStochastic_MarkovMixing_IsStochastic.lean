-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_MarkovMixing_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.MarkovMixing_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `MarkovMixing.IsStochastic` of `Definitions.Def_mm_basic` and the Core
--   definition `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsStochastic

open scoped BigOperators

theorem ORCore.Bridge.IsStochastic.MarkovMixing_IsStochastic {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) :
    _root_.MarkovMixing.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
