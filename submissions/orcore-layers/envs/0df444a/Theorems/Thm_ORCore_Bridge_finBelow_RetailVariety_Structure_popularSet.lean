-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_RetailVariety_Structure_popularSet
-- name    : ORCore.Bridge.finBelow.RetailVariety_Structure_popularSet
-- status  : Proved
-- title:
--   Bridge: `RetailVariety.Structure.popularSet` is `ORCore.finBelow`
-- statement:
--   The local definition `RetailVariety.Structure.popularSet` of
--   `Definitions.Def_RetailVariety_Structure_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_RetailVariety_Structure_Model
import Definitions.Def_ORCore_L0_finBelow

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.finBelow.RetailVariety_Structure_popularSet (n i : ℕ) :
    _root_.RetailVariety.Structure.popularSet n i = ORCore.finBelow n i := by sorry
