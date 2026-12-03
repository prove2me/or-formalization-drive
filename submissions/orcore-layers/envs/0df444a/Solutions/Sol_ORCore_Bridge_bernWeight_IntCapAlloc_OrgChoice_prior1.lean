-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.IntCapAlloc_OrgChoice_prior1

import Mathlib
import Definitions.Def_IntCapAlloc_OrgChoice_Model
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (p : ℝ) (t : Bool) :
    _root_.IntCapAlloc.OrgChoice.prior1 p t = ORCore.bernWeight p t :=
  rfl
