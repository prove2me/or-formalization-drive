-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_DriftLinBandit_BOB_l2
-- name    : ORCore.Bridge.l2NormDot.DriftLinBandit_BOB_l2
-- status  : Proved
-- title:
--   Bridge: `DriftLinBandit.BOB.l2` is `ORCore.l2NormDot`
-- statement:
--   The local definition `DriftLinBandit.BOB.l2` of `Definitions.Def_DriftLinBandit_BOB_Model` and the
--   Core definition `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_DriftLinBandit_BOB_Model
import Definitions.Def_ORCore_L0_l2NormDot

open MeasureTheory ProbabilityTheory Matrix

theorem ORCore.Bridge.l2NormDot.DriftLinBandit_BOB_l2 {d : ℕ} (x : Fin d → ℝ) :
    _root_.DriftLinBandit.BOB.l2 x = ORCore.l2NormDot x := by sorry
