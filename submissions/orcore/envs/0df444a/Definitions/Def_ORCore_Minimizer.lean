-- Graph-refinement submission | Definitions.Def_ORCore_Minimizer
-- name    : ORCore_Minimizer
-- status  : Definition
-- title:
--   Minimizer, maximizer and optimal value of a function over a set
-- statement:
--   For $f : \alpha \to \mathbb{R}$ and a feasible set $S$: $x$ is a minimizer when $x \in S$ and
--   $f(x) \le f(y)$ for all $y \in S$; the optimal value is $\inf_{x \in S} f(x)$ in the extended
--   reals, so it is $+\infty$ when $S$ is empty and $-\infty$ when $f$ is unbounded below on $S$.

import Mathlib

namespace ORCore

/-- `x` is feasible and no feasible point has a smaller value of `f`. -/
def IsMinimizerOn {α : Type*} (f : α → ℝ) (S : Set α) (x : α) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, f x ≤ f y

/-- `x` is feasible and no feasible point has a larger value of `f`. -/
def IsMaximizerOn {α : Type*} (f : α → ℝ) (S : Set α) (x : α) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, f y ≤ f x

/-- The optimal value of `minimize f over S`: `⊤` when `S` is empty, `⊥` when unbounded. -/
noncomputable def minValue {α : Type*} (f : α → ℝ) (S : Set α) : EReal :=
  ⨅ x ∈ S, (f x : EReal)

/-- The optimal value of `maximize f over S`: `⊥` when `S` is empty, `⊤` when unbounded. -/
noncomputable def maxValue {α : Type*} (f : α → ℝ) (S : Set α) : EReal :=
  ⨆ x ∈ S, (f x : EReal)

end ORCore
