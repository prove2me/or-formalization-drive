-- Prove2me | solution 1 for ORCore.Bridge.IsDist.IsingLTL_BeliefProp_IsDistribution

import Mathlib
import Definitions.Def_IsingLTL_BeliefProp_TVDist
import Definitions.Def_ORCore_L0_IsDist

theorem solution {X : Type*} [Fintype X] (p : X → ℝ) :
    _root_.IsingLTL.BeliefProp.IsDistribution p ↔ ORCore.IsDist p :=
  Iff.rfl
