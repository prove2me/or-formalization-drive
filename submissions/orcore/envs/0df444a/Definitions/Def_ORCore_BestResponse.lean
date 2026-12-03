-- Graph-refinement submission | Definitions.Def_ORCore_BestResponse
-- name    : ORCore_BestResponse
-- status  : Definition
-- title:
--   Best response in a finite strategic-form game
-- statement:
--   In a game with payoffs $u_i$, the strategy $s_i$ of player $i$ is a best response to $s_{-i}$ when
--   no unilateral deviation $t$ of player $i$ gives a higher payoff. The conventions (players `ι`,
--   strategies `S i`, payoffs `u : ι → (∀ i, S i) → ℝ`) are those of `AGT`, the game definitions the
--   largest number of works build on.

import Mathlib

namespace ORCore.Game

variable {ι : Type*} [DecidableEq ι] {S : ι → Type*}

/-- Player `i` cannot gain by deviating from the profile `s`. -/
def IsBestResponse (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) (i : ι) : Prop :=
  ∀ t : S i, u i (Function.update s i t) ≤ u i s

end ORCore.Game
