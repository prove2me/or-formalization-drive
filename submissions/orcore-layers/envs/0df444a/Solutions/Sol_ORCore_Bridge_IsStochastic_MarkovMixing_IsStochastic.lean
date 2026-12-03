-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.MarkovMixing_IsStochastic

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsStochastic

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) :
    _root_.MarkovMixing.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
