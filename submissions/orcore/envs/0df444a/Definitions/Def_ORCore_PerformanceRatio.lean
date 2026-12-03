-- Graph-refinement submission | Definitions.Def_ORCore_PerformanceRatio
-- name    : ORCore_PerformanceRatio
-- status  : Definition
-- title:
--   Approximation ratio and competitive ratio
-- statement:
--   For a minimization problem with instances $\sigma$, algorithm cost $\mathrm{alg}(\sigma)$ and
--   optimal cost $\mathrm{opt}(\sigma)$: the algorithm is an $\alpha$-approximation when
--   $\mathrm{alg}(\sigma) \le \alpha\,\mathrm{opt}(\sigma)$ for all $\sigma$, and $c$-competitive when
--   $\mathrm{alg}(\sigma) \le c\,\mathrm{opt}(\sigma) + a$ for a constant $a$. For maximization the
--   inequality is $\mathrm{opt}(\sigma) \le \alpha\,\mathrm{alg}(\sigma)$.

import Mathlib

namespace ORCore

variable {I : Type*}

/-- `alg` is an `α`-approximation for a minimization problem with optimal cost `opt`. -/
def IsApproxMin (alg opt : I → ℝ) (α : ℝ) : Prop := ∀ σ, alg σ ≤ α * opt σ

/-- `alg` is an `α`-approximation for a maximization problem with optimal value `opt`. -/
def IsApproxMax (alg opt : I → ℝ) (α : ℝ) : Prop := ∀ σ, opt σ ≤ α * alg σ

/-- The online algorithm with cost `alg` is `c`-competitive against the offline cost `opt`. -/
def IsCompetitive (alg opt : I → ℝ) (c : ℝ) : Prop := ∃ a : ℝ, ∀ σ, alg σ ≤ c * opt σ + a

end ORCore
