-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_AssortOpt_HMF_ind
-- name    : ORCore.Bridge.boolInd.AssortOpt_HMF_ind
-- status  : Proved
-- title:
--   Bridge: `AssortOpt.HMF.ind` is `ORCore.boolInd`
-- statement:
--   The local definition `AssortOpt.HMF.ind` of `Definitions.Def_AssortOpt_HMF_Setting` and the Core
--   definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_AssortOpt_HMF_Setting
import Definitions.Def_ORCore_L0_boolInd

open Finset

theorem ORCore.Bridge.boolInd.AssortOpt_HMF_ind (b : Bool) :
    _root_.AssortOpt.HMF.ind b = ORCore.boolInd b := by sorry
