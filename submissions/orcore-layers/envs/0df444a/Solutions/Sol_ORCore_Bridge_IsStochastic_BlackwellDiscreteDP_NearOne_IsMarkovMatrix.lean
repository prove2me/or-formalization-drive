-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.BlackwellDiscreteDP_NearOne_IsMarkovMatrix

import Mathlib
import Definitions.Def_BlackwellDiscreteDP_NearOne_LimitMatrix
import Definitions.Def_ORCore_L0_IsStochastic

open Filter Topology Matrix

theorem solution {n : Type*} [Fintype n] [DecidableEq n] (P : Matrix n n ℝ) :
    _root_.BlackwellDiscreteDP.NearOne.IsMarkovMatrix P ↔ ORCore.IsStochastic P :=
  Iff.rfl
