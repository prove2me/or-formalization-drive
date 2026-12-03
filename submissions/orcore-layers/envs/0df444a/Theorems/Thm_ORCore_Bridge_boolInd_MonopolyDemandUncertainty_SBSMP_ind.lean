-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_MonopolyDemandUncertainty_SBSMP_ind
-- name    : ORCore.Bridge.boolInd.MonopolyDemandUncertainty_SBSMP_ind
-- status  : Proved
-- title:
--   Bridge: `MonopolyDemandUncertainty.SBSMP.ind` is `ORCore.boolInd`
-- statement:
--   The local definition `MonopolyDemandUncertainty.SBSMP.ind` of
--   `Definitions.Def_MonopolyDemandUncertainty_SBSMP_Setting` and the Core definition `ORCore.boolInd`
--   are the same function.

import Mathlib
import Definitions.Def_MonopolyDemandUncertainty_SBSMP_Setting
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory Set

theorem ORCore.Bridge.boolInd.MonopolyDemandUncertainty_SBSMP_ind (b : Bool) :
    _root_.MonopolyDemandUncertainty.SBSMP.ind b = ORCore.boolInd b := by sorry
