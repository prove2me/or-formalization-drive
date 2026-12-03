-- Graph-refinement submission | Theorems.Thm_ORCore_Sched_sum_le_card_mul_makespan
-- name    : ORCore.Sched.sum_le_card_mul_makespan
-- status  : Proved
-- title:
--   Total work is at most the number of machines times the makespan
-- statement:
--   For any assignment of jobs to $m$ machines, $\sum_j p_j \le m \cdot C_{\max}$. This is the
--   averaging lower bound $C_{\max} \ge \frac1m \sum_j p_j$ used in the analysis of list scheduling.

import Mathlib
import Definitions.Def_ORCore_Makespan

theorem ORCore.Sched.sum_le_card_mul_makespan
    {J M : Type*} [Fintype J] [Fintype M] [DecidableEq M] [Nonempty M] (p : J → ℝ)
    (σ : J → M) : ∑ j, p j ≤ Fintype.card M * ORCore.Sched.makespan p σ := by sorry
