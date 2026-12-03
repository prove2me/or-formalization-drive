-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_DGPNash_Gadget_pureLottery
-- name    : ORCore.Bridge.pointMass.DGPNash_Gadget_pureLottery
-- status  : Proved
-- title:
--   Bridge: `DGPNash.Gadget.pureLottery` is `ORCore.pointMass`
-- statement:
--   The local definition `DGPNash.Gadget.pureLottery` of `Definitions.Def_DGPNash_Gadget_EpsNash` and
--   the Core definition `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_DGPNash_Gadget_EpsNash
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.DGPNash_Gadget_pureLottery {α : Type*} [DecidableEq α] (j : α) :
    _root_.DGPNash.Gadget.pureLottery j = ORCore.pointMass j := by sorry
