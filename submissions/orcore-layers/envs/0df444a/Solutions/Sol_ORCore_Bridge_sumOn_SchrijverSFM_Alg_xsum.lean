-- Prove2me | solution 1 for ORCore.Bridge.sumOn.SchrijverSFM_Alg_xsum

import Mathlib
import Definitions.Def_SchrijverSFM_Alg_Setting
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem solution {n : ℕ} (x : Fin n → ℝ) (U : Finset (Fin n)) :
    _root_.SchrijverSFM.Alg.xsum x U = ORCore.sumOn x U :=
  rfl
