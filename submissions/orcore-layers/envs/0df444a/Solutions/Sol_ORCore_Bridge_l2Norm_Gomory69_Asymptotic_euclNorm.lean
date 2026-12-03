-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.Gomory69_Asymptotic_euclNorm

import Mathlib
import Definitions.Def_Gomory69_Asymptotic_IntegerProgram
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.Gomory69.Asymptotic.euclNorm v = ORCore.l2Norm v :=
  rfl
