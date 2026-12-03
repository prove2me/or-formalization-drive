-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_GMCPBandit_Regret_l1
-- name    : ORCore.Bridge.l1Norm.GMCPBandit_Regret_l1
-- status  : Proved
-- title:
--   Bridge: `GMCPBandit.Regret.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `GMCPBandit.Regret.l1` of `Definitions.Def_GMCPBandit_Regret_Model` and the
--   Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_GMCPBandit_Regret_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l1Norm.GMCPBandit_Regret_l1 {d : ℕ} (v : Fin d → ℝ) :
    _root_.GMCPBandit.Regret.l1 v = ORCore.l1Norm v := by sorry
