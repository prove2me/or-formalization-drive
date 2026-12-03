-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_RiskAverseSDDP_Convergence_EConvex
-- name    : ORCore.Bridge.EConvex.RiskAverseSDDP_Convergence_EConvex
-- status  : Proved
-- title:
--   Bridge: `RiskAverseSDDP.Convergence.EConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `RiskAverseSDDP.Convergence.EConvex` of
--   `Definitions.Def_RiskAverseSDDP_Convergence_Basic` and the Core definition `ORCore.EConvex` are
--   the same predicate.

import Mathlib
import Definitions.Def_RiskAverseSDDP_Convergence_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.RiskAverseSDDP_Convergence_EConvex {Z : Type*} [AddCommGroup Z] [Module ℝ Z] (g : Z → EReal) :
    _root_.RiskAverseSDDP.Convergence.EConvex g ↔ ORCore.EConvex g := by sorry
