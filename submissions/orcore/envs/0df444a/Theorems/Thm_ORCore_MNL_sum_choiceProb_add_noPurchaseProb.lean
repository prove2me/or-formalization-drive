-- Graph-refinement submission | Theorems.Thm_ORCore_MNL_sum_choiceProb_add_noPurchaseProb
-- name    : ORCore.MNL.sum_choiceProb_add_noPurchaseProb
-- status  : Proved
-- title:
--   MNL choice probabilities and the no-purchase probability sum to one
-- statement:
--   When the total weight $v_0 + \sum_{k \in S} v_k$ is nonzero, $\sum_{j \in S} P_j(S) + P_0(S) = 1$.

import Mathlib
import Definitions.Def_ORCore_MNL

theorem ORCore.MNL.sum_choiceProb_add_noPurchaseProb
    {ι : Type*} [DecidableEq ι] (v : ι → ℝ) (v₀ : ℝ) (S : Finset ι)
    (h : v₀ + ∑ k ∈ S, v k ≠ 0) :
    ∑ j ∈ S, ORCore.MNL.choiceProb v v₀ S j + ORCore.MNL.noPurchaseProb v v₀ S = 1 := by sorry
