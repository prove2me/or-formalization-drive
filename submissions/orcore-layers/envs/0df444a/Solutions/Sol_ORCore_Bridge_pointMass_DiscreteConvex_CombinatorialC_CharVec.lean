-- Prove2me | solution 1 for ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialC_CharVec

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialC_CharVec
import Definitions.Def_ORCore_L0_pointMass

theorem solution {W : Type*} [DecidableEq W] (i : W) :
    _root_.DiscreteConvex.CombinatorialC.CharVec i = ORCore.pointMass i :=
  rfl
