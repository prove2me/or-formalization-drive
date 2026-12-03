-- Prove2me | solution 1 for ORCore.Bridge.fiber.TwoDegenerateGraphs_classificationGroup

import Mathlib
import Definitions.Def_CompactnessAndDegeneracy
import Definitions.Def_ORCore_L0_fiber

open Filter Finset SimpleGraph
open scoped Topology

theorem solution {ι γ : Type*} [Fintype ι] [DecidableEq γ] (classify : ι → γ) (group : γ) :
    _root_.TwoDegenerateGraphs.classificationGroup classify group = ORCore.fiber classify group :=
  rfl
