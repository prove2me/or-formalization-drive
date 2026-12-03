-- Graph-refinement submission | Definitions.Def_ORCore_HittingTime
-- name    : ORCore_HittingTime
-- status  : Definition
-- title:
--   Hitting time of a set along a path
-- statement:
--   For a path $x_0, x_1, \dots$ and a set $A$, the hitting time is the first $n$ with $x_n \in A$,
--   and $\infty$ when the path never enters $A$.

import Mathlib

namespace ORCore

/-- The first time the path `x` is in `A`; `⊤` if never. -/
noncomputable def hitTime {S : Type*} (x : ℕ → S) (A : Set S) : ℕ∞ :=
  ⨅ n ∈ {n : ℕ | x n ∈ A}, (n : ℕ∞)

end ORCore
