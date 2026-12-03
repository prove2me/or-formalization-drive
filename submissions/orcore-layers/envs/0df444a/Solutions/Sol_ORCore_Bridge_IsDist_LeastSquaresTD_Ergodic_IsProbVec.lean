-- Prove2me | solution 1 for ORCore.Bridge.IsDist.LeastSquaresTD_Ergodic_IsProbVec

import Mathlib
import Definitions.Def_LeastSquaresTD_Ergodic_LSTD
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory Matrix

theorem solution {X : Type*} [Fintype X] [DecidableEq X] (ν : X → ℝ) :
    _root_.LeastSquaresTD.Ergodic.IsProbVec ν ↔ ORCore.IsDist ν :=
  Iff.rfl
