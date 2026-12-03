-- Graph-refinement submission | Definitions.Def_ORCore_WalkCost
-- name    : ORCore_WalkCost
-- status  : Definition
-- title:
--   Cost of a walk and shortest walks in a weighted digraph
-- statement:
--   For arc costs $c(v,w)$, the cost of the walk $v_0, v_1, \dots, v_k$ is $\sum_{i<k} c(v_i,
--   v_{i+1})$. A shortest walk from $s$ to $t$ has the smallest cost among all walks from $s$ to $t$.

import Mathlib

namespace ORCore.Graph

variable {V : Type*}

/-- The cost of a walk given as the list of its vertices. -/
def walkCost (c : V → V → ℝ) : List V → ℝ
  | [] => 0
  | [_] => 0
  | v :: w :: l => c v w + walkCost c (w :: l)

/-- The list `l` is a walk from `s` to `t`. -/
def IsWalkFromTo (s t : V) (l : List V) : Prop := l.head? = some s ∧ l.getLast? = some t

/-- `l` is a cheapest walk from `s` to `t`. -/
def IsShortestWalk (c : V → V → ℝ) (s t : V) (l : List V) : Prop :=
  IsWalkFromTo s t l ∧ ∀ l', IsWalkFromTo s t l' → walkCost c l ≤ walkCost c l'

end ORCore.Graph
