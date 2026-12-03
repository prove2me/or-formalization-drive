-- Prove2me | solution 1 for ORCore.Bridge.IsDist.BuckPassing_Det_IsDistribution

import Mathlib
import Definitions.Def_BuckPassing_Det_Model
import Definitions.Def_ORCore_L0_IsDist

open Classical Finset Filter

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (mu : V → ℝ) :
    _root_.BuckPassing.Det.IsDistribution mu ↔ ORCore.IsDist mu :=
  Iff.rfl
