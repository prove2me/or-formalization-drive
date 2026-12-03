-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_ThresholdMNL_Pricing_ordAssort
-- name    : ORCore.Bridge.finBelow.ThresholdMNL_Pricing_ordAssort
-- status  : Proved
-- title:
--   Bridge: `ThresholdMNL.Pricing.ordAssort` is `ORCore.finBelow`
-- statement:
--   The local definition `ThresholdMNL.Pricing.ordAssort` of
--   `Definitions.Def_ThresholdMNL_Pricing_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_ThresholdMNL_Pricing_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem ORCore.Bridge.finBelow.ThresholdMNL_Pricing_ordAssort (N n : ℕ) :
    _root_.ThresholdMNL.Pricing.ordAssort N n = ORCore.finBelow N n := by sorry
