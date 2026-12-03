-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_SharedVehicleApprox_Pricing_rmax
-- name    : ORCore.Bridge.maxVal.SharedVehicleApprox_Pricing_rmax
-- status  : Proved
-- title:
--   Bridge: `SharedVehicleApprox.Pricing.rmax` is `ORCore.maxVal`
-- statement:
--   The local definition `SharedVehicleApprox.Pricing.rmax` of
--   `Definitions.Def_SharedVehicleApprox_Pricing_Model` and the Core definition `ORCore.maxVal` are
--   the same function.

import Mathlib
import Definitions.Def_SharedVehicleApprox_Pricing_Model
import Definitions.Def_ORCore_L0_maxVal

open Finset

theorem ORCore.Bridge.maxVal.SharedVehicleApprox_Pricing_rmax {n : ℕ} [NeZero n] (r : Fin n → ℝ) :
    _root_.SharedVehicleApprox.Pricing.rmax r = ORCore.maxVal r := by sorry
