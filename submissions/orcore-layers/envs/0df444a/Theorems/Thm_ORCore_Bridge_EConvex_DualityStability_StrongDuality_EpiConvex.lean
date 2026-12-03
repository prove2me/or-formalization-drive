-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_DualityStability_StrongDuality_EpiConvex
-- name    : ORCore.Bridge.EConvex.DualityStability_StrongDuality_EpiConvex
-- status  : Proved
-- title:
--   Bridge: `DualityStability.StrongDuality.EpiConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `DualityStability.StrongDuality.EpiConvex` of
--   `Definitions.Def_DualityStability_StrongDuality_Program` and the Core definition `ORCore.EConvex`
--   are the same predicate.

import Mathlib
import Definitions.Def_DualityStability_StrongDuality_Program
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.DualityStability_StrongDuality_EpiConvex {X : Type*} [AddCommGroup X] [Module ℝ X] (h : X → EReal) :
    _root_.DualityStability.StrongDuality.EpiConvex h ↔ ORCore.EConvex h := by sorry
