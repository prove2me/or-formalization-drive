-- Prove2me | solution 1 for ORCore.Bridge.supVal.SONATA_Undir_Lmx

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_supVal

theorem solution {m : ℕ} (Li : Fin m → ℝ) :
    _root_.SONATA.Undir.Lmx Li = ORCore.supVal Li :=
  rfl
