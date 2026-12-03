-- Prove2me | solution 1 for ORCore.Bridge.timeReversal.MarkovMixing_timeReversal

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_timeReversal

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ) :
    _root_.MarkovMixing.timeReversal P π = ORCore.timeReversal P π :=
  rfl
