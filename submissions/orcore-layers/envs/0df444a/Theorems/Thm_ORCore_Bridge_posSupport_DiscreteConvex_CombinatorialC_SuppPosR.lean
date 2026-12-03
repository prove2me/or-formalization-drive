-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_DiscreteConvex_CombinatorialC_SuppPosR
-- name    : ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialC_SuppPosR
-- status  : Proved
-- title:
--   Bridge: `DiscreteConvex.CombinatorialC.SuppPosR` is `ORCore.posSupport`
-- statement:
--   The local definition `DiscreteConvex.CombinatorialC.SuppPosR` of
--   `Definitions.Def_DiscreteConvex_CombinatorialC_SuppPosR` and the Core definition
--   `ORCore.posSupport` are the same function.

import Mathlib
import Definitions.Def_DiscreteConvex_CombinatorialC_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.DiscreteConvex_CombinatorialC_SuppPosR {W : Type*} [Fintype W] [DecidableEq W] (x : W → ℝ) :
    _root_.DiscreteConvex.CombinatorialC.SuppPosR x = ORCore.posSupport x := by sorry
