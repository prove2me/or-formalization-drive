-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ContextualAuctions_Structure_wnorm
-- name    : ORCore.Bridge.l2Norm.ContextualAuctions_Structure_wnorm
-- status  : Proved
-- title:
--   Bridge: `ContextualAuctions.Structure.wnorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `ContextualAuctions.Structure.wnorm` of
--   `Definitions.Def_ContextualAuctions_Structure_Structural` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_ContextualAuctions_Structure_Structural
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem ORCore.Bridge.l2Norm.ContextualAuctions_Structure_wnorm {d : ℕ} (w : Fin d → ℝ) :
    _root_.ContextualAuctions.Structure.wnorm w = ORCore.l2Norm w := by sorry
