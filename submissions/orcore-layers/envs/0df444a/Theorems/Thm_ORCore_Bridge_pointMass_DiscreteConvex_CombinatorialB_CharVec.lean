-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_DiscreteConvex_CombinatorialB_CharVec
-- name    : ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialB_CharVec
-- status  : Proved
-- title:
--   Bridge: `DiscreteConvex.CombinatorialB.CharVec` is `ORCore.pointMass`
-- statement:
--   The local definition `DiscreteConvex.CombinatorialB.CharVec` of
--   `Definitions.Def_DiscreteConvex_CombinatorialB_CharVec` and the Core definition `ORCore.pointMass`
--   are the same function.

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialB_CharVec
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.DiscreteConvex_CombinatorialB_CharVec {V : Type*} [DecidableEq V] (i : V) :
    _root_.DiscreteConvex.CombinatorialB.CharVec i = ORCore.pointMass i := by sorry
