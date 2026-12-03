-- Prove2me | solution 1 for ORCore.Bridge.maxVal.SharedVehicleApprox_Pricing_rmax

import Mathlib
import Definitions.Def_SharedVehicleApprox_Pricing_Model
import Definitions.Def_ORCore_L0_maxVal

open Finset

theorem solution {n : ℕ} [NeZero n] (r : Fin n → ℝ) :
    _root_.SharedVehicleApprox.Pricing.rmax r = ORCore.maxVal r :=
  rfl
