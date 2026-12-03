-- Prove2me | solution 1 for ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialB_SuppPosR

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialB_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (x : V → ℝ) :
    _root_.DiscreteConvex.CombinatorialB.SuppPosR x = ORCore.posSupport x :=
  rfl
