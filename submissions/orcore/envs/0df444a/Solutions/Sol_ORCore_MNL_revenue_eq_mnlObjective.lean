-- Prove2me | solution 1 for ORCore.MNL.revenue_eq_mnlObjective

import Mathlib
import Definitions.Def_ORCore_MNL
import Definitions.Def_ChoiceCDLP_MNL_mnlObjective

theorem solution
    {ι : Type*} [DecidableEq ι] (r v : ι → ℝ) (v₀ : ℝ) (S : Finset ι) :
    ORCore.MNL.revenue r v v₀ S = ChoiceCDLP.MNL.mnlObjective v r v₀ S := by
  unfold ORCore.MNL.revenue ORCore.MNL.choiceProb ChoiceCDLP.MNL.mnlObjective
  have hd : (∑ j ∈ S, v j + v₀) = v₀ + ∑ k ∈ S, v k := add_comm _ _
  rw [hd, Finset.sum_div]
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [if_pos hj]
  ring
