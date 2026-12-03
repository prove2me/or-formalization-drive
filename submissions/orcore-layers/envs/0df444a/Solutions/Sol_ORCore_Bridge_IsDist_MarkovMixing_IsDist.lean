-- Prove2me | solution 1 for ORCore.Bridge.IsDist.MarkovMixing_IsDist

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsDist

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (μ : V → ℝ) :
    _root_.MarkovMixing.IsDist μ ↔ ORCore.IsDist μ :=
  Iff.rfl
