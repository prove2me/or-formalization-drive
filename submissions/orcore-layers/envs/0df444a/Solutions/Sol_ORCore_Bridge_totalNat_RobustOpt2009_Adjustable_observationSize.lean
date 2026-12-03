-- Prove2me | solution 1 for ORCore.Bridge.totalNat.RobustOpt2009_Adjustable_observationSize

import Mathlib
import Definitions.Def_RobustOpt2009_Adjustable_Model
import Definitions.Def_ORCore_L0_totalNat

open scoped BigOperators

theorem solution {n : ℕ} (k : Fin n → ℕ) :
    _root_.RobustOpt2009.Adjustable.observationSize k = ORCore.totalNat k :=
  rfl
