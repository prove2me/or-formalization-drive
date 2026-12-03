-- Graph-refinement submission | Definitions.Def_ORCore_Drift
-- name    : ORCore_Drift
-- status  : Definition
-- title:
--   One-step drift of a function along a finite Markov chain
-- statement:
--   For a transition matrix $P$ on a finite state space and $f : V \to \mathbb{R}$, the drift is
--   $(\Delta f)(x) = \sum_y P(x,y) f(y) - f(x)$. A Foster-Lyapunov condition is a bound $\Delta f \le
--   -\varepsilon$ outside a finite set.

import Mathlib

namespace ORCore

variable {V : Type*} [Fintype V]

/-- The drift `∑ y, P x y * f y - f x` of `f` at `x`. -/
def drift (P : Matrix V V ℝ) (f : V → ℝ) (x : V) : ℝ := ∑ y, P x y * f y - f x

/-- Foster-Lyapunov drift condition: `f ≥ 0` and the drift is at most `-ε` outside `C`. -/
def IsLyapunov (P : Matrix V V ℝ) (f : V → ℝ) (ε : ℝ) (C : Set V) : Prop :=
  (∀ x, 0 ≤ f x) ∧ ∀ x, x ∉ C → drift P f x ≤ -ε

end ORCore
