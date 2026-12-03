-- Graph-refinement submission | Definitions.Def_ORCore_Queue
-- name    : ORCore_Queue
-- status  : Definition
-- title:
--   Lindley recursion and birth-death rates of a single queue
-- statement:
--   The waiting time of the $n$-th customer of a single-server FIFO queue with service times $s_n$ and
--   interarrival times $a_n$ follows Lindley's recursion $W_0 = 0$, $W_{n+1} = (W_n + s_n - a_n)^+$. A
--   birth-death process on $\mathbb{N}$ has rate $\lambda_j$ from $j$ to $j+1$ and $\mu_j$ from $j$ to
--   $j-1$; the M/M/1 queue is the case of constant rates, with stationary law $(1-\rho)\rho^n$.

import Mathlib

namespace ORCore.Queue

/-- Lindley's recursion for waiting times: `W 0 = 0`, `W (n+1) = max (W n + s n - a n) 0`. -/
def lindley (s a : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => max (lindley s a n + s n - a n) 0

/-- Transition rates of the birth-death process with birth rates `lam` and death rates `mu`. -/
def birthDeathRates (lam mu : ℕ → ℝ) (j k : ℕ) : ℝ :=
  if k = j + 1 then lam j else if j = k + 1 then mu j else 0

/-- `p` satisfies the detailed-balance equations `lam j * p j = mu (j+1) * p (j+1)`. -/
def IsBirthDeathBalanced (lam mu : ℕ → ℝ) (p : ℕ → ℝ) : Prop :=
  ∀ j, lam j * p j = mu (j + 1) * p (j + 1)

/-- The stationary law `(1 - ρ) ρ^n` of the M/M/1 queue with traffic intensity `ρ`. -/
def mm1Stationary (ρ : ℝ) (n : ℕ) : ℝ := (1 - ρ) * ρ ^ n

end ORCore.Queue
