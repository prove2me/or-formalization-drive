-- Graph-refinement submission | Definitions.Def_ORCore_Generator
-- name    : ORCore_Generator
-- status  : Definition
-- title:
--   Generator matrix of a finite continuous-time Markov chain
-- statement:
--   A matrix $Q$ on a finite state space is a generator (Q-matrix) when its off-diagonal entries are
--   nonnegative and every row sums to zero. A distribution $\pi$ is stationary for $Q$ when $\pi Q =
--   0$.

import Mathlib

namespace ORCore

variable {V : Type*} [Fintype V]

/-- `Q` is a generator: nonnegative off the diagonal, rows sum to zero. -/
def IsGenerator (Q : Matrix V V ℝ) : Prop :=
  (∀ i j, i ≠ j → 0 ≤ Q i j) ∧ ∀ i, ∑ j, Q i j = 0

/-- `π` is a stationary distribution of the chain with generator `Q`. -/
def IsStationaryGen (Q : Matrix V V ℝ) (π : V → ℝ) : Prop :=
  (∀ x, 0 ≤ π x) ∧ ∑ x, π x = 1 ∧ Matrix.vecMul π Q = 0

end ORCore
