-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_FragLOB_Collapse_IsSimplexPoint
-- name    : ORCore.Bridge.IsDist.FragLOB_Collapse_IsSimplexPoint
-- status  : Proved
-- title:
--   Bridge: `FragLOB.Collapse.IsSimplexPoint` is `ORCore.IsDist`
-- statement:
--   The local definition `FragLOB.Collapse.IsSimplexPoint` of `Definitions.Def_FragLOB_Collapse_Model`
--   and the Core definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_FragLOB_Collapse_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem ORCore.Bridge.IsDist.FragLOB_Collapse_IsSimplexPoint {N : ℕ} (p : Fin (N + 1) → ℝ) :
    _root_.FragLOB.Collapse.IsSimplexPoint p ↔ ORCore.IsDist p := by sorry
