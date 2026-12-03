-- Prove2me | solution 1 for ORCore.Sched.sum_le_card_mul_makespan

import Mathlib
import Definitions.Def_ORCore_Makespan

theorem solution
    {J M : Type*} [Fintype J] [Fintype M] [DecidableEq M] [Nonempty M] (p : J → ℝ)
    (σ : J → M) : ∑ j, p j ≤ Fintype.card M * ORCore.Sched.makespan p σ := by
  have h1 : ∑ j, p j = ∑ i, ORCore.Sched.machineLoad p σ i := by
    unfold ORCore.Sched.machineLoad
    exact (Finset.sum_fiberwise Finset.univ σ p).symm
  rw [h1]
  calc ∑ i, ORCore.Sched.machineLoad p σ i ≤ ∑ _i : M, ORCore.Sched.makespan p σ :=
        Finset.sum_le_sum fun i _ =>
          Finset.le_sup' (ORCore.Sched.machineLoad p σ) (Finset.mem_univ i)
    _ = Fintype.card M * ORCore.Sched.makespan p σ := by simp
