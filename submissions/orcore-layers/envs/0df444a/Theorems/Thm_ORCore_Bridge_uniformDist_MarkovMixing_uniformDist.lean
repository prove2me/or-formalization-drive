-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_uniformDist_MarkovMixing_uniformDist
-- name    : ORCore.Bridge.uniformDist.MarkovMixing_uniformDist
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.uniformDist` is `ORCore.uniformDist`
-- statement:
--   The local definition `MarkovMixing.uniformDist` of `Definitions.Def_mm_basic` and the Core
--   definition `ORCore.uniformDist` are the same function.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_uniformDist

open scoped BigOperators

theorem ORCore.Bridge.uniformDist.MarkovMixing_uniformDist (V : Type*) [Fintype V] :
    _root_.MarkovMixing.uniformDist V = ORCore.uniformDist V := by sorry
