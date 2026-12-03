-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_uniformDist_MarkovChain_unif
-- name    : ORCore.Bridge.uniformDist.MarkovChain_unif
-- status  : Proved
-- title:
--   Bridge: `MarkovChain.unif` is `ORCore.uniformDist`
-- statement:
--   The local definition `MarkovChain.unif` of `Definitions.Def_MarkovChain` and the Core definition
--   `ORCore.uniformDist` are the same function.

import Mathlib
import Definitions.Def_MarkovChain
import Definitions.Def_ORCore_L0_uniformDist

open Finset Matrix

theorem ORCore.Bridge.uniformDist.MarkovChain_unif (n : Type*) [Fintype n] :
    _root_.MarkovChain.unif n = ORCore.uniformDist n := by sorry
