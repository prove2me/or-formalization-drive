-- Prove2me | solution 1 for ORCore.Bridge.pointMass.SchrijverSFM_Alg_chi

import Mathlib
import Definitions.Def_SchrijverSFM_Alg_Setting
import Definitions.Def_ORCore_L0_pointMass

open Classical

theorem solution {n : ℕ} (u : Fin n) :
    _root_.SchrijverSFM.Alg.chi u = ORCore.pointMass u :=
  rfl
