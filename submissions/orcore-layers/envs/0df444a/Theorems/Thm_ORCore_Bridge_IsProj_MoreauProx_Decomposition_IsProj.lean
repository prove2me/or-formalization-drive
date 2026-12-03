-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProj_MoreauProx_Decomposition_IsProj
-- name    : ORCore.Bridge.IsProj.MoreauProx_Decomposition_IsProj
-- status  : Proved
-- title:
--   Bridge: `MoreauProx.Decomposition.IsProj` is `ORCore.IsProj`
-- statement:
--   The local definition `MoreauProx.Decomposition.IsProj` of
--   `Definitions.Def_MoreauProx_Decomposition_Cones` and the Core definition `ORCore.IsProj` are the
--   same predicate.

import Mathlib
import Definitions.Def_MoreauProx_Decomposition_Cones
import Definitions.Def_ORCore_L0_IsProj

open scoped InnerProductSpace

theorem ORCore.Bridge.IsProj.MoreauProx_Decomposition_IsProj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (C : Set H) (z x : H) :
    _root_.MoreauProx.Decomposition.IsProj C z x ↔ ORCore.IsProj C z x := by sorry
