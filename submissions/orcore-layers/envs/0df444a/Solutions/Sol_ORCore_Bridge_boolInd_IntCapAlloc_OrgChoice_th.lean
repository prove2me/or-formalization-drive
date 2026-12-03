-- Prove2me | solution 1 for ORCore.Bridge.boolInd.IntCapAlloc_OrgChoice_th

import Mathlib
import Definitions.Def_IntCapAlloc_OrgChoice_Model
import Definitions.Def_ORCore_L0_boolInd

theorem solution (b : Bool) :
    _root_.IntCapAlloc.OrgChoice.th b = ORCore.boolInd b :=
  rfl
