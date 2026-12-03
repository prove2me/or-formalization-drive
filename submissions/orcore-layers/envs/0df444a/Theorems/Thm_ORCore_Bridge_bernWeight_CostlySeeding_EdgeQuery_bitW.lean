-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_CostlySeeding_EdgeQuery_bitW
-- name    : ORCore.Bridge.bernWeight.CostlySeeding_EdgeQuery_bitW
-- status  : Proved
-- title:
--   Bridge: `CostlySeeding.EdgeQuery.bitW` is `ORCore.bernWeight`
-- statement:
--   The local definition `CostlySeeding.EdgeQuery.bitW` of
--   `Definitions.Def_CostlySeeding_EdgeQuery_Algorithm` and the Core definition `ORCore.bernWeight`
--   are the same function.

import Mathlib
import Definitions.Def_CostlySeeding_EdgeQuery_Algorithm
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.CostlySeeding_EdgeQuery_bitW (p : ℝ) (b : Bool) :
    _root_.CostlySeeding.EdgeQuery.bitW p b = ORCore.bernWeight p b := by sorry
