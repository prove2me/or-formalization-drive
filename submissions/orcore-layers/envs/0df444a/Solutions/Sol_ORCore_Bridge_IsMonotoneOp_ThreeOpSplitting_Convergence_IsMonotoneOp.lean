-- Prove2me | solution 1 for ORCore.Bridge.IsMonotoneOp.ThreeOpSplitting_Convergence_IsMonotoneOp

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsMonotoneOp

open InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.IsMonotoneOp A ↔ ORCore.IsMonotoneOp A :=
  Iff.rfl
