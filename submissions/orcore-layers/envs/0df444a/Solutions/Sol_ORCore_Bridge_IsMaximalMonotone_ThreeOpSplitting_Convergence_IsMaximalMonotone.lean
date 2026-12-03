-- Prove2me | solution 1 for ORCore.Bridge.IsMaximalMonotone.ThreeOpSplitting_Convergence_IsMaximalMonotone

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L1_IsMaximalMonotone

open InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.IsMaximalMonotone A ↔ ORCore.IsMaximalMonotone A :=
  Iff.rfl
