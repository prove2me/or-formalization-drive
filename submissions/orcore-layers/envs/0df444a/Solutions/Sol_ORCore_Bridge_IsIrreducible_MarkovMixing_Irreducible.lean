-- Prove2me | solution 1 for ORCore.Bridge.IsIrreducible.MarkovMixing_Irreducible

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_IsIrreducible

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) :
    _root_.MarkovMixing.Irreducible P ↔ ORCore.IsIrreducible P :=
  Iff.rfl
