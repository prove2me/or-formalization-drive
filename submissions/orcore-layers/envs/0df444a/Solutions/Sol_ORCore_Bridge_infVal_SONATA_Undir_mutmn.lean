-- Prove2me | solution 1 for ORCore.Bridge.infVal.SONATA_Undir_mutmn

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_infVal

theorem solution {m : ℕ} (μt : Fin m → ℝ) :
    _root_.SONATA.Undir.mutmn μt = ORCore.infVal μt :=
  rfl
