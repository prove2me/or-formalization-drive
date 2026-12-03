-- Prove2me | solution 1 for ORCore.MNL.sum_choiceProb_add_noPurchaseProb

import Mathlib
import Definitions.Def_ORCore_MNL

theorem solution
    {ι : Type*} [DecidableEq ι] (v : ι → ℝ) (v₀ : ℝ) (S : Finset ι)
    (h : v₀ + ∑ k ∈ S, v k ≠ 0) :
    ∑ j ∈ S, ORCore.MNL.choiceProb v v₀ S j + ORCore.MNL.noPurchaseProb v v₀ S = 1 := by
  unfold ORCore.MNL.choiceProb ORCore.MNL.noPurchaseProb
  rw [Finset.sum_congr rfl (fun j hj => if_pos hj), ← Finset.sum_div, ← add_div, add_comm]
  exact div_self h
