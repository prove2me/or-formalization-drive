-- Prove2me | solution 1 for ORCore.Bridge.dot.IsingLTL_FreeEntropy_pairing

import Mathlib
import Definitions.Def_IsingLTL_FreeEntropy_IsingModel
import Definitions.Def_ORCore_L0_dot

theorem solution {X : Type*} [Fintype X] (ν : X → ℝ) (f : X → ℝ) :
    _root_.IsingLTL.FreeEntropy.pairing ν f = ORCore.dot f ν :=
  rfl
