-- Prove2me | solution 1 for ORCore.Bridge.supVal.HochbaumShmoys_Uniform_largestBin

import Mathlib
import Definitions.Def_HochbaumShmoys_Uniform_AllPack
import Definitions.Def_ORCore_L0_supVal

theorem solution {m : ℕ} (b : Fin m → ℝ) :
    _root_.HochbaumShmoys.Uniform.largestBin b = ORCore.supVal b :=
  rfl
