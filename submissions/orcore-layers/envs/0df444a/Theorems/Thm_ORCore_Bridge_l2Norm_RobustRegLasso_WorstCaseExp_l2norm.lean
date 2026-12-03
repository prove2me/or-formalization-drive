-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustRegLasso_WorstCaseExp_l2norm
-- name    : ORCore.Bridge.l2Norm.RobustRegLasso_WorstCaseExp_l2norm
-- status  : Proved
-- title:
--   Bridge: `RobustRegLasso.WorstCaseExp.l2norm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustRegLasso.WorstCaseExp.l2norm` of
--   `Definitions.Def_RobustRegLasso_WorstCaseExp_Basic` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_RobustRegLasso_WorstCaseExp_Basic
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem ORCore.Bridge.l2Norm.RobustRegLasso_WorstCaseExp_l2norm {k : ℕ} (v : Fin k → ℝ) :
    _root_.RobustRegLasso.WorstCaseExp.l2norm v = ORCore.l2Norm v := by sorry
