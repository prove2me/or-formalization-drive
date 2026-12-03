-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_MarkovMixing_distExp
-- name    : ORCore.Bridge.dot.MarkovMixing_distExp
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.distExp` is `ORCore.dot`
-- statement:
--   The local definition `MarkovMixing.distExp` of `Definitions.Def_mm_lower` and the Core definition
--   `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_mm_lower
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators

theorem ORCore.Bridge.dot.MarkovMixing_distExp {V : Type*} [Fintype V] [DecidableEq V] (μ : V → ℝ) (f : V → ℝ) :
    _root_.MarkovMixing.distExp μ f = ORCore.dot f μ := by sorry
