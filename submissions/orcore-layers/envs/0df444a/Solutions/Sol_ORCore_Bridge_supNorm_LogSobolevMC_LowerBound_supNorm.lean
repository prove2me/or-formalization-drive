-- Prove2me | solution 1 for ORCore.Bridge.supNorm.LogSobolevMC_LowerBound_supNorm

import Mathlib
import Definitions.Def_LogSobolevMC_LowerBound_Setting
import Definitions.Def_ORCore_L0_supNorm

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (f : V → ℝ) :
    _root_.LogSobolevMC.LowerBound.supNorm f = ORCore.supNorm f :=
  rfl
