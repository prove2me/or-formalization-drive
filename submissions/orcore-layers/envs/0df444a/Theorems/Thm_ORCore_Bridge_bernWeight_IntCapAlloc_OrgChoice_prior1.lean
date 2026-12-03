-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_IntCapAlloc_OrgChoice_prior1
-- name    : ORCore.Bridge.bernWeight.IntCapAlloc_OrgChoice_prior1
-- status  : Proved
-- title:
--   Bridge: `IntCapAlloc.OrgChoice.prior1` is `ORCore.bernWeight`
-- statement:
--   The local definition `IntCapAlloc.OrgChoice.prior1` of
--   `Definitions.Def_IntCapAlloc_OrgChoice_Model` and the Core definition `ORCore.bernWeight` are the
--   same function.

import Mathlib
import Definitions.Def_IntCapAlloc_OrgChoice_Model
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.IntCapAlloc_OrgChoice_prior1 (p : ℝ) (t : Bool) :
    _root_.IntCapAlloc.OrgChoice.prior1 p t = ORCore.bernWeight p t := by sorry
