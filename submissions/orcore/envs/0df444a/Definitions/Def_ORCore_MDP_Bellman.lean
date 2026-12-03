-- Graph-refinement submission | Definitions.Def_ORCore_MDP_Bellman
-- name    : ORCore_MDP_Bellman
-- status  : Definition
-- title:
--   Bellman operators of a finite discounted Markov decision process
-- statement:
--   For a finite MDP with transition probabilities $P(s' \mid s,a)$, rewards $r(s,a)$ and discount
--   $\gamma$: the one-step value $Q_V(s,a) = r(s,a) + \gamma \sum_{s'} P(s'\mid s,a) V(s')$, the
--   policy operator $(T_\pi V)(s) = \sum_a \pi(a\mid s) Q_V(s,a)$ and the optimality operator $(TV)(s)
--   = \max_a Q_V(s,a)$. The data are plain functions, as in the reinforcement-learning definitions
--   (`IsPolicy`, `IsTransitionKernel`) that most works reuse.

import Mathlib

namespace ORCore.MDP

variable {S A : Type*} [Fintype S] [Fintype A]

/-- The one-step lookahead value `r s a + γ ∑ s', P s a s' * V s'`. -/
def qValue (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (V : S → ℝ) (s : S) (a : A) : ℝ :=
  r s a + γ * ∑ s', P s a s' * V s'

/-- The Bellman operator of the randomized stationary policy `π`. -/
def bellmanPolicy (π : S → A → ℝ) (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ)
    (V : S → ℝ) (s : S) : ℝ :=
  ∑ a, π s a * qValue P r γ V s a

/-- The Bellman optimality operator `(T V) s = max over a of qValue`. -/
noncomputable def bellmanOpt [Nonempty A] (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ)
    (V : S → ℝ) (s : S) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (qValue P r γ V s)

/-- `V` solves the Bellman optimality equation. -/
def IsOptimalValue [Nonempty A] (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ)
    (V : S → ℝ) : Prop :=
  bellmanOpt P r γ V = V

/-- The deterministic stationary policy `π` is greedy with respect to `V`. -/
def IsGreedy (π : S → A) (P : S → A → S → ℝ) (r : S → A → ℝ) (γ : ℝ) (V : S → ℝ) : Prop :=
  ∀ s a, qValue P r γ V s a ≤ qValue P r γ V s (π s)

end ORCore.MDP
