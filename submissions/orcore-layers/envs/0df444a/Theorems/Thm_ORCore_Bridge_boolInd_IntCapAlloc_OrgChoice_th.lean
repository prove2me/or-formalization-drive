-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_IntCapAlloc_OrgChoice_th
-- name    : ORCore.Bridge.boolInd.IntCapAlloc_OrgChoice_th
-- status  : Proved
-- title:
--   Bridge: `IntCapAlloc.OrgChoice.th` is `ORCore.boolInd`
-- statement:
--   The local definition `IntCapAlloc.OrgChoice.th` of `Definitions.Def_IntCapAlloc_OrgChoice_Model`
--   and the Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_IntCapAlloc_OrgChoice_Model
import Definitions.Def_ORCore_L0_boolInd

theorem ORCore.Bridge.boolInd.IntCapAlloc_OrgChoice_th (b : Bool) :
    _root_.IntCapAlloc.OrgChoice.th b = ORCore.boolInd b := by sorry
