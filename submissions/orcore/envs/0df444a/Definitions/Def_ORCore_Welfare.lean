-- Graph-refinement submission | Definitions.Def_ORCore_Welfare
-- name    : ORCore_Welfare
-- status  : Definition
-- title:
--   Social welfare and price of anarchy bound
-- statement:
--   The social welfare of a strategy profile $s$ is $\sum_i u_i(s)$. The price of anarchy is at most
--   $\rho$ when every pure Nash equilibrium has welfare at least $1/\rho$ of the welfare of any
--   profile, written without division as $W(t) \le \rho\, W(s)$.

import Mathlib
import Definitions.Def_agt_games

namespace ORCore.Game

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*}

/-- Social welfare: the sum of all players' payoffs. -/
def welfare (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) : ℝ := ∑ i, u i s

/-- `s` maximizes social welfare. -/
def IsWelfareOptimal (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) : Prop :=
  ∀ t, welfare u t ≤ welfare u s

/-- The price of anarchy of pure Nash equilibria is at most `ρ`. -/
def PoABound (u : ι → (∀ i, S i) → ℝ) (ρ : ℝ) : Prop :=
  ∀ s, AGT.IsPureNash u s → ∀ t, welfare u t ≤ ρ * welfare u s

end ORCore.Game
