-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.StructEstMDP_FiniteTime_frobNorm

import Mathlib
import Definitions.Def_StructEstMDP_FiniteTime_Setting
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory

theorem solution {S A : Type*} [Fintype S] [Fintype A] (f : S → A → ℝ) :
    _root_.StructEstMDP.FiniteTime.frobNorm f = ORCore.frobNorm f :=
  rfl
