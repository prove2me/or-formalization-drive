-- Prove2me | solution 1 for ORCore.Bridge.uniformDist.MarkovChain_unif

import Mathlib
import Definitions.Def_MarkovChain
import Definitions.Def_ORCore_L0_uniformDist

open Finset Matrix

theorem solution (n : Type*) [Fintype n] :
    _root_.MarkovChain.unif n = ORCore.uniformDist n :=
  rfl
