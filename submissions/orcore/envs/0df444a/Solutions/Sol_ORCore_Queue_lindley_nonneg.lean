-- Prove2me | solution 1 for ORCore.Queue.lindley_nonneg

import Mathlib
import Definitions.Def_ORCore_Queue

theorem solution
    (s a : ℕ → ℝ) (n : ℕ) : 0 ≤ ORCore.Queue.lindley s a n := by
  cases n with
  | zero => simp [ORCore.Queue.lindley]
  | succ k => simp [ORCore.Queue.lindley]
