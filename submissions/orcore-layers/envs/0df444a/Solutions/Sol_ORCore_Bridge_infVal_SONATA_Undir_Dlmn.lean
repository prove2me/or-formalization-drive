-- Prove2me | solution 1 for ORCore.Bridge.infVal.SONATA_Undir_Dlmn

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_infVal

theorem solution {m : ℕ} (Dl : Fin m → ℝ) :
    _root_.SONATA.Undir.Dlmn Dl = ORCore.infVal Dl :=
  rfl
