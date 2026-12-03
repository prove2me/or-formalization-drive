-- Graph-refinement submission | Definitions.Def_ORCore_FlowNetwork
-- name    : ORCore_FlowNetwork
-- status  : Definition
-- title:
--   Flows and cuts in a capacitated network
-- statement:
--   On a finite node set with capacities $u(v,w) \ge 0$: an $s$-$t$ flow satisfies $0 \le f \le u$ and
--   conservation at every node other than $s$ and $t$; its value is the net flow out of $s$; the
--   capacity of a cut $X \ni s$, $t \notin X$, is $\sum_{v \in X, w \notin X} u(v,w)$.

import Mathlib

namespace ORCore.Flow

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `f` is an `s`-`t` flow under capacities `cap`. -/
def IsFlow (cap : V → V → ℝ) (s t : V) (f : V → V → ℝ) : Prop :=
  (∀ v w, 0 ≤ f v w ∧ f v w ≤ cap v w) ∧
    ∀ v, v ≠ s → v ≠ t → ∑ w, f w v = ∑ w, f v w

/-- The value of a flow: net flow out of the source. -/
def flowValue (s : V) (f : V → V → ℝ) : ℝ := ∑ w, f s w - ∑ w, f w s

/-- `f` is a maximum `s`-`t` flow. -/
def IsMaxFlow (cap : V → V → ℝ) (s t : V) (f : V → V → ℝ) : Prop :=
  IsFlow cap s t f ∧ ∀ g, IsFlow cap s t g → flowValue s g ≤ flowValue s f

/-- `X` separates `s` from `t`. -/
def IsCut (s t : V) (X : Finset V) : Prop := s ∈ X ∧ t ∉ X

/-- The capacity of the cut `X`. -/
def cutCapacity (cap : V → V → ℝ) (X : Finset V) : ℝ := ∑ v ∈ X, ∑ w ∈ Xᶜ, cap v w

end ORCore.Flow
