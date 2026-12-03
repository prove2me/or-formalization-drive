-- Prove2me | solution 1 for ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Accel_IsCocoercive

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_IsCocoercive

open InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (β : ℝ) (C : H → H) :
    _root_.ThreeOpSplitting.Accel.IsCocoercive β C ↔ ORCore.IsCocoercive β C :=
  Iff.rfl
