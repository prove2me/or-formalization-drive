-- Graph-refinement submission | Definitions.Def_ORCore_Quantile
-- name    : ORCore_Quantile
-- status  : Definition
-- title:
--   Survival function and quantile of a real distribution
-- statement:
--   For a probability measure $\mu$ on $\mathbb{R}$ with distribution function $F$: the survival
--   function is $\bar F(x) = 1 - F(x)$ and the quantile at level $p$ is $F^{-1}(p) = \inf\{x : p \le
--   F(x)\}$.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

/-- The survival function `F̄ x = 1 - F x`. -/
noncomputable def survival (μ : Measure ℝ) (x : ℝ) : ℝ := 1 - cdf μ x

/-- The quantile (generalized inverse of the distribution function) at level `p`. -/
noncomputable def quantile (μ : Measure ℝ) (p : ℝ) : ℝ := sInf {x : ℝ | p ≤ cdf μ x}

end ORCore
