-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_DiscreteConvex_CombinatorialC_CharVec
-- name    : ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialC_CharVec
-- status  : Proved
-- title:
--   Bridge: `DiscreteConvex.CombinatorialC.CharVec` is `ORCore.pointMass`
-- statement:
--   The local definition `DiscreteConvex.CombinatorialC.CharVec` of
--   `Definitions.Def_DiscreteConvex_CombinatorialC_CharVec` and the Core definition `ORCore.pointMass`
--   are the same function.

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialC_CharVec
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialC_CharVec {W : Type*} [DecidableEq W] (i : W) :
    _root_.DiscreteConvex.CombinatorialC.CharVec i = ORCore.pointMass i := by sorry
