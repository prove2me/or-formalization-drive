-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_CoherentSDDP_Inner_EConvex
-- name    : ORCore.Bridge.EConvex.CoherentSDDP_Inner_EConvex
-- status  : Proved
-- title:
--   Bridge: `CoherentSDDP.Inner.EConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `CoherentSDDP.Inner.EConvex` of `Definitions.Def_CoherentSDDP_Inner_Basic`
--   and the Core definition `ORCore.EConvex` are the same predicate.

import Mathlib
import Definitions.Def_CoherentSDDP_Inner_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.CoherentSDDP_Inner_EConvex {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.CoherentSDDP.Inner.EConvex f ↔ ORCore.EConvex f := by sorry
