-- Prove2me | solution 1 for ORCore.MDP.bellmanOpt_mono

import Mathlib
import Definitions.Def_ORCore_MDP_Bellman

theorem solution
    {S A : Type*} [Fintype S] [Fintype A] [Nonempty A] (P : S → A → S → ℝ) (r : S → A → ℝ)
    (γ : ℝ) (hP : ∀ s a s', 0 ≤ P s a s') (hγ : 0 ≤ γ) (V W : S → ℝ) (hVW : V ≤ W) :
    ORCore.MDP.bellmanOpt P r γ V ≤ ORCore.MDP.bellmanOpt P r γ W := by
  intro s
  unfold ORCore.MDP.bellmanOpt
  apply Finset.sup'_le
  intro a _
  refine le_trans ?_ (Finset.le_sup' (ORCore.MDP.qValue P r γ W s) (Finset.mem_univ a))
  unfold ORCore.MDP.qValue
  have h : ∑ s', P s a s' * V s' ≤ ∑ s', P s a s' * W s' :=
    Finset.sum_le_sum fun s' _ => mul_le_mul_of_nonneg_left (hVW s') (hP s a s')
  nlinarith [mul_le_mul_of_nonneg_left h hγ]
