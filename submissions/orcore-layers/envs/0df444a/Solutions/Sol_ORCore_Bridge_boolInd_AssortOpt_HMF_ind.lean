-- Prove2me | solution 1 for ORCore.Bridge.boolInd.AssortOpt_HMF_ind

import Mathlib
import Definitions.Def_AssortOpt_HMF_Setting
import Definitions.Def_ORCore_L0_boolInd

open Finset

theorem solution (b : Bool) :
    _root_.AssortOpt.HMF.ind b = ORCore.boolInd b :=
  rfl
