-- Prove2me | solution 1 for ORCore.Bridge.supVal.ResolvingNRM_FRUpper_lamMax

import Mathlib
import Definitions.Def_ResolvingNRM_FRUpper_Model
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem solution {n : ℕ} (lam : Fin n → ℝ) :
    _root_.ResolvingNRM.FRUpper.lamMax lam = ORCore.supVal lam :=
  rfl
