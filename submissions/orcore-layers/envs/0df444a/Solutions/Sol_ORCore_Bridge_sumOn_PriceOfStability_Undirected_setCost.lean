-- Prove2me | solution 1 for ORCore.Bridge.sumOn.PriceOfStability_Undirected_setCost

import Mathlib
import Definitions.Def_PriceOfStability_Undirected_Model
import Definitions.Def_ORCore_L0_sumOn

theorem solution {E : Type*} [Fintype E] [DecidableEq E] (c : E → ℝ) (F : Finset E) :
    _root_.PriceOfStability.Undirected.setCost c F = ORCore.sumOn c F :=
  rfl
