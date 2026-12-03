-- Prove2me | solution 1 for ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialC_SuppPosR

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialC_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

theorem solution {W : Type*} [Fintype W] [DecidableEq W] (x : W → ℝ) :
    _root_.DiscreteConvex.CombinatorialC.SuppPosR x = ORCore.posSupport x :=
  rfl
