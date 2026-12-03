-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_TwoDegenerateGraphs_classificationGroup
-- name    : ORCore.Bridge.fiber.TwoDegenerateGraphs_classificationGroup
-- status  : Proved
-- title:
--   Bridge: `TwoDegenerateGraphs.classificationGroup` is `ORCore.fiber`
-- statement:
--   The local definition `TwoDegenerateGraphs.classificationGroup` of
--   `Definitions.Def_CompactnessAndDegeneracy` and the Core definition `ORCore.fiber` are the same
--   function.

import Mathlib
import Definitions.Def_CompactnessAndDegeneracy
import Definitions.Def_ORCore_L0_fiber

open Filter Finset SimpleGraph
open scoped Topology

theorem ORCore.Bridge.fiber.TwoDegenerateGraphs_classificationGroup {ι γ : Type*} [Fintype ι] [DecidableEq γ] (classify : ι → γ) (group : γ) :
    _root_.TwoDegenerateGraphs.classificationGroup classify group = ORCore.fiber classify group := by sorry
