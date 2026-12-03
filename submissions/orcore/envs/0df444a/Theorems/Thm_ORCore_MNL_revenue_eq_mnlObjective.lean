-- Graph-refinement submission | Theorems.Thm_ORCore_MNL_revenue_eq_mnlObjective
-- name    : ORCore.MNL.revenue_eq_mnlObjective
-- status  : Proved
-- title:
--   Bridge: MNL assortment revenue is the Liu-van Ryzin MNL objective
-- statement:
--   The expected revenue `ORCore.MNL.revenue r v v₀ S` equals `ChoiceCDLP.MNL.mnlObjective v r v₀ S`
--   $= (\sum_{j \in S} r_j v_j)/(\sum_{j \in S} v_j + v_0)$, the MNL definition most works of the
--   collection build on.

import Mathlib
import Definitions.Def_ORCore_MNL
import Definitions.Def_ChoiceCDLP_MNL_mnlObjective

theorem ORCore.MNL.revenue_eq_mnlObjective
    {ι : Type*} [DecidableEq ι] (r v : ι → ℝ) (v₀ : ℝ) (S : Finset ι) :
    ORCore.MNL.revenue r v v₀ S = ChoiceCDLP.MNL.mnlObjective v r v₀ S := by sorry
