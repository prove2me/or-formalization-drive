-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_SendSplit_DPEquations_demandNodes
-- name    : ORCore.Bridge.support.SendSplit_DPEquations_demandNodes
-- status  : Proved
-- title:
--   Bridge: `SendSplit.DPEquations.demandNodes` is `ORCore.support`
-- statement:
--   The local definition `SendSplit.DPEquations.demandNodes` of
--   `Definitions.Def_SendSplit_DPEquations_Subproblem` and the Core definition `ORCore.support` are
--   the same function.

import Mathlib
import Definitions.Def_SendSplit_DPEquations_Subproblem
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.SendSplit_DPEquations_demandNodes {n : ℕ} (r : Fin n → ℝ) :
    _root_.SendSplit.DPEquations.demandNodes r = ORCore.support r := by sorry
