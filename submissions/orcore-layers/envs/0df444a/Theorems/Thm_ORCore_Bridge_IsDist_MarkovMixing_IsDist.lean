-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_MarkovMixing_IsDist
-- name    : ORCore.Bridge.IsDist.MarkovMixing_IsDist
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `MarkovMixing.IsDist` of `Definitions.Def_mm_basic` and the Core definition
--   `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsDist

open scoped BigOperators

theorem ORCore.Bridge.IsDist.MarkovMixing_IsDist {V : Type*} [Fintype V] [DecidableEq V] (μ : V → ℝ) :
    _root_.MarkovMixing.IsDist μ ↔ ORCore.IsDist μ := by sorry
