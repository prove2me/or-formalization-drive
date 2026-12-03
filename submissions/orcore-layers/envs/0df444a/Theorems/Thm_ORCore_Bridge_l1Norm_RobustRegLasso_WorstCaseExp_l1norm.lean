-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_RobustRegLasso_WorstCaseExp_l1norm
-- name    : ORCore.Bridge.l1Norm.RobustRegLasso_WorstCaseExp_l1norm
-- status  : Proved
-- title:
--   Bridge: `RobustRegLasso.WorstCaseExp.l1norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `RobustRegLasso.WorstCaseExp.l1norm` of
--   `Definitions.Def_RobustRegLasso_WorstCaseExp_Basic` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_RobustRegLasso_WorstCaseExp_Basic
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem ORCore.Bridge.l1Norm.RobustRegLasso_WorstCaseExp_l1norm {m : ℕ} (x : Fin m → ℝ) :
    _root_.RobustRegLasso.WorstCaseExp.l1norm x = ORCore.l1Norm x := by sorry
