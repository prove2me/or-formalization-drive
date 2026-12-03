-- Prove2me | solution 1 for ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialB_CharVec

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialB_CharVec
import Definitions.Def_ORCore_L0_pointMass

theorem solution {V : Type*} [DecidableEq V] (i : V) :
    _root_.DiscreteConvex.CombinatorialB.CharVec i = ORCore.pointMass i :=
  rfl
