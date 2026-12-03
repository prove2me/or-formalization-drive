-- Prove2me | solution 1 for ORCore.Bridge.supVal.SONATA_Undir_Ltmx

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_supVal

theorem solution {m : ℕ} (Lt : Fin m → ℝ) :
    _root_.SONATA.Undir.Ltmx Lt = ORCore.supVal Lt :=
  rfl
