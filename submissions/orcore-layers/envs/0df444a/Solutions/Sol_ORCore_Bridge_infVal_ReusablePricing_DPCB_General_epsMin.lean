-- Prove2me | solution 1 for ORCore.Bridge.infVal.ReusablePricing_DPCB_General_epsMin

import Mathlib
import Definitions.Def_ReusablePricing_DPCB_Control
import Definitions.Def_ORCore_L0_infVal

open Finset

theorem solution (P : _root_.ReusablePricing.DPCB.General) (ε : Fin P.K → ℝ) :
    _root_.ReusablePricing.DPCB.General.epsMin P ε = ORCore.infVal ε :=
  rfl
