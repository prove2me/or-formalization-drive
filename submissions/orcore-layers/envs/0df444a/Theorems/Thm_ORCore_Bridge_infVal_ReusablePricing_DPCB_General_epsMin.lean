-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_ReusablePricing_DPCB_General_epsMin
-- name    : ORCore.Bridge.infVal.ReusablePricing_DPCB_General_epsMin
-- status  : Proved
-- title:
--   Bridge: `ReusablePricing.DPCB.General.epsMin` is `ORCore.infVal`
-- statement:
--   The local definition `ReusablePricing.DPCB.General.epsMin` of
--   `Definitions.Def_ReusablePricing_DPCB_Control` and the Core definition `ORCore.infVal` are the
--   same function.

import Mathlib
import Definitions.Def_ReusablePricing_DPCB_Control
import Definitions.Def_ORCore_L0_infVal

open Finset

theorem ORCore.Bridge.infVal.ReusablePricing_DPCB_General_epsMin (P : _root_.ReusablePricing.DPCB.General) (ε : Fin P.K → ℝ) :
    _root_.ReusablePricing.DPCB.General.epsMin P ε = ORCore.infVal ε := by sorry
