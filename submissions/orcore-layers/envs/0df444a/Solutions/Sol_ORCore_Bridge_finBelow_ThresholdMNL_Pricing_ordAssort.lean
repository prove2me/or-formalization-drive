-- Prove2me | solution 1 for ORCore.Bridge.finBelow.ThresholdMNL_Pricing_ordAssort

import Mathlib
import Definitions.Def_ThresholdMNL_Pricing_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem solution (N n : ℕ) :
    _root_.ThresholdMNL.Pricing.ordAssort N n = ORCore.finBelow N n :=
  rfl
