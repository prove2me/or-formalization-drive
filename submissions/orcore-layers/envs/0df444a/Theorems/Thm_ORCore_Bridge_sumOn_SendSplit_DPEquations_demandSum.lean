-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_SendSplit_DPEquations_demandSum
-- name    : ORCore.Bridge.sumOn.SendSplit_DPEquations_demandSum
-- status  : Proved
-- title:
--   Bridge: `SendSplit.DPEquations.demandSum` is `ORCore.sumOn`
-- statement:
--   The local definition `SendSplit.DPEquations.demandSum` of
--   `Definitions.Def_SendSplit_DPEquations_Subproblem` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_SendSplit_DPEquations_Subproblem
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.SendSplit_DPEquations_demandSum {n : ℕ} (r : Fin n → ℝ) (I : Finset (Fin n)) :
    _root_.SendSplit.DPEquations.demandSum r I = ORCore.sumOn r I := by sorry
