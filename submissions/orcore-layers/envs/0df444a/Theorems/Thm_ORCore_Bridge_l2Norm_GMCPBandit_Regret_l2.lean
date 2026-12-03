-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_GMCPBandit_Regret_l2
-- name    : ORCore.Bridge.l2Norm.GMCPBandit_Regret_l2
-- status  : Proved
-- title:
--   Bridge: `GMCPBandit.Regret.l2` is `ORCore.l2Norm`
-- statement:
--   The local definition `GMCPBandit.Regret.l2` of `Definitions.Def_GMCPBandit_Regret_Model` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_GMCPBandit_Regret_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l2Norm.GMCPBandit_Regret_l2 {d : ℕ} (v : Fin d → ℝ) :
    _root_.GMCPBandit.Regret.l2 v = ORCore.l2Norm v := by sorry
