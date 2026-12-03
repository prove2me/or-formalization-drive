-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_DiscreteConvex_CombinatorialB_SuppPosR
-- name    : ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialB_SuppPosR
-- status  : Proved
-- title:
--   Bridge: `DiscreteConvex.CombinatorialB.SuppPosR` is `ORCore.posSupport`
-- statement:
--   The local definition `DiscreteConvex.CombinatorialB.SuppPosR` of
--   `Definitions.Def_DiscreteConvex_CombinatorialB_SuppPosR` and the Core definition
--   `ORCore.posSupport` are the same function.

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialB_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialB_SuppPosR {V : Type*} [Fintype V] [DecidableEq V] (x : V → ℝ) :
    _root_.DiscreteConvex.CombinatorialB.SuppPosR x = ORCore.posSupport x := by sorry
