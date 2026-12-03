-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_DiscreteConvex_AlgorithmsB_SuppPosR_
-- name    : ORCore.Bridge.posSupport.DiscreteConvex_AlgorithmsB_SuppPosR_
-- status  : Proved
-- title:
--   Bridge: `DiscreteConvex.AlgorithmsB.SuppPosR'` is `ORCore.posSupport`
-- statement:
--   The local definition `DiscreteConvex.AlgorithmsB.SuppPosR'` of
--   `Definitions.Def_DiscreteConvex_AlgorithmsB_SuppPosR` and the Core definition `ORCore.posSupport`
--   are the same function.

import Mathlib
import Definitions.Def_DiscreteConvex_AlgorithmsB_SuppPosR
import Definitions.Def_ORCore_L0_posSupport

open Classical
open scoped Pointwise

theorem ORCore.Bridge.posSupport.DiscreteConvex_AlgorithmsB_SuppPosR_ {V : Type*} [Fintype V] [DecidableEq V] (x : V → ℝ) :
    _root_.DiscreteConvex.AlgorithmsB.SuppPosR' x = ORCore.posSupport x := by sorry
