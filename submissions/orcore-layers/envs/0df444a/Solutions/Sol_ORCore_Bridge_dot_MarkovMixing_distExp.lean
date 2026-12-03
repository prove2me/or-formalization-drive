-- Prove2me | solution 1 for ORCore.Bridge.dot.MarkovMixing_distExp

import Mathlib
import Definitions.Def_mm_lower
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (μ : V → ℝ) (f : V → ℝ) :
    _root_.MarkovMixing.distExp μ f = ORCore.dot f μ :=
  rfl
