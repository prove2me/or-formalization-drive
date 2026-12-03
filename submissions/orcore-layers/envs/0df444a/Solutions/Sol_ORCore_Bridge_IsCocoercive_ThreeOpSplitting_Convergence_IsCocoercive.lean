-- Prove2me | solution 1 for ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Convergence_IsCocoercive

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsCocoercive

open InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (β : ℝ) (C : H → H) :
    _root_.ThreeOpSplitting.Convergence.IsCocoercive β C ↔ ORCore.IsCocoercive β C :=
  Iff.rfl
