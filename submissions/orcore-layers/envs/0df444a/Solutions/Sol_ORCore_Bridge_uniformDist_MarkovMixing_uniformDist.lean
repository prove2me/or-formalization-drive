-- Prove2me | solution 1 for ORCore.Bridge.uniformDist.MarkovMixing_uniformDist

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_uniformDist

open scoped BigOperators

theorem solution (V : Type*) [Fintype V] :
    _root_.MarkovMixing.uniformDist V = ORCore.uniformDist V :=
  rfl
