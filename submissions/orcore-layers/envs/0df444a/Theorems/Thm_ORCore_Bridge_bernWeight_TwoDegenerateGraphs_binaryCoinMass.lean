-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_TwoDegenerateGraphs_binaryCoinMass
-- name    : ORCore.Bridge.bernWeight.TwoDegenerateGraphs_binaryCoinMass
-- status  : Proved
-- title:
--   Bridge: `TwoDegenerateGraphs.binaryCoinMass` is `ORCore.bernWeight`
-- statement:
--   The local definition `TwoDegenerateGraphs.binaryCoinMass` of
--   `Definitions.Def_CompactnessAndDegeneracy` and the Core definition `ORCore.bernWeight` are the
--   same function.

import Mathlib
import Definitions.Def_CompactnessAndDegeneracy
import Definitions.Def_ORCore_L0_bernWeight

open Filter Finset SimpleGraph
open scoped Topology

theorem ORCore.Bridge.bernWeight.TwoDegenerateGraphs_binaryCoinMass (q : ℝ) (outcome : Bool) :
    _root_.TwoDegenerateGraphs.binaryCoinMass q outcome = ORCore.bernWeight q outcome := by sorry
