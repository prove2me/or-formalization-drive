-- Prove2me | solution 1 for ORCore.Bridge.infVal.LogSobolevMC_LowerBound_piMin

import Mathlib
import Definitions.Def_LogSobolevMC_LowerBound_Setting
import Definitions.Def_ORCore_L0_infVal

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (π : V → ℝ) :
    _root_.LogSobolevMC.LowerBound.piMin π = ORCore.infVal π :=
  rfl
