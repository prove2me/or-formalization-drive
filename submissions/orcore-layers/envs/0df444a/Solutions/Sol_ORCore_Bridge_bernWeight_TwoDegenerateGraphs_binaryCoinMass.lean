-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.TwoDegenerateGraphs_binaryCoinMass

import Mathlib
import Definitions.Def_CompactnessAndDegeneracy
import Definitions.Def_ORCore_L0_bernWeight

open Filter Finset SimpleGraph
open scoped Topology

theorem solution (q : ℝ) (outcome : Bool) :
    _root_.TwoDegenerateGraphs.binaryCoinMass q outcome = ORCore.bernWeight q outcome :=
  rfl
