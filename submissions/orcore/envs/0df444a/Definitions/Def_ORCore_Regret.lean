-- Graph-refinement submission | Definitions.Def_ORCore_Regret
-- name    : ORCore_Regret
-- status  : Definition
-- title:
--   External regret and pseudo-regret
-- statement:
--   For losses $\ell_t(a)$ and a played sequence $a_t$ over $T$ rounds, the external regret is
--   $\sum_{t<T} \ell_t(a_t) - \min_b \sum_{t<T} \ell_t(b)$. For a stochastic bandit with mean rewards
--   $\mu_a$, the pseudo-regret of the played arms is $\sum_{t<T} (\max_b \mu_b - \mu_{a_t})$.

import Mathlib

namespace ORCore

variable {A : Type*} [Fintype A] [Nonempty A]

/-- Regret against the best fixed action in hindsight, for losses. -/
noncomputable def externalRegret (loss : ℕ → A → ℝ) (a : ℕ → A) (T : ℕ) : ℝ :=
  ∑ t ∈ Finset.range T, loss t (a t) -
    Finset.univ.inf' Finset.univ_nonempty (fun b => ∑ t ∈ Finset.range T, loss t b)

/-- Pseudo-regret of the arm sequence `a` in a bandit with mean rewards `μ`. -/
noncomputable def pseudoRegret (μ : A → ℝ) (a : ℕ → A) (T : ℕ) : ℝ :=
  ∑ t ∈ Finset.range T, (Finset.univ.sup' Finset.univ_nonempty μ - μ (a t))

end ORCore
