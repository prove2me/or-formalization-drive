-- Prove2me | solution 1 for ORCore.Bridge.IsDist.StructEstMDP_FiniteTime_IsDist

import Mathlib
import Definitions.Def_StructEstMDP_FiniteTime_Setting
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem solution {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.StructEstMDP.FiniteTime.IsDist μ ↔ ORCore.IsDist μ :=
  Iff.rfl
