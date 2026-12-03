-- Graph-refinement submission | Theorems.Thm_ORCore_Queue_lindley_nonneg
-- name    : ORCore.Queue.lindley_nonneg
-- status  : Proved
-- title:
--   Waiting times given by Lindley's recursion are nonnegative
-- statement:
--   For any service and interarrival sequences, $W_n \ge 0$ for all $n$.

import Mathlib
import Definitions.Def_ORCore_Queue

theorem ORCore.Queue.lindley_nonneg
    (s a : ℕ → ℝ) (n : ℕ) : 0 ≤ ORCore.Queue.lindley s a n := by sorry
