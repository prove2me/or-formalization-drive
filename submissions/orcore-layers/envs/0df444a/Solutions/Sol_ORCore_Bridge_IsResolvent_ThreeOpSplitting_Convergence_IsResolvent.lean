-- Prove2me | solution 1 for ORCore.Bridge.IsResolvent.ThreeOpSplitting_Convergence_IsResolvent

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsResolvent

open InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (γ : ℝ) (A : H → Set H) (J : H → H) :
    _root_.ThreeOpSplitting.Convergence.IsResolvent γ A J ↔ ORCore.IsResolvent γ A J :=
  Iff.rfl
