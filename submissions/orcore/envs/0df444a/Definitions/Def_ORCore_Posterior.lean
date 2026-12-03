-- Graph-refinement submission | Definitions.Def_ORCore_Posterior
-- name    : ORCore_Posterior
-- status  : Definition
-- title:
--   Bayes posterior on a finite parameter set
-- statement:
--   For a prior $\pi_0$ on a finite set $\Theta$ and a likelihood $L(\theta, x)$, the posterior after
--   observing $x$ is $\pi(\theta \mid x) = \pi_0(\theta) L(\theta,x) / \sum_{\theta'} \pi_0(\theta')
--   L(\theta',x)$, and the marginal likelihood of $x$ is the denominator.

import Mathlib

namespace ORCore

variable {Θ X : Type*} [Fintype Θ]

/-- The marginal likelihood `∑ θ, prior θ * lik θ x` of the observation `x`. -/
def marginalLik (prior : Θ → ℝ) (lik : Θ → X → ℝ) (x : X) : ℝ := ∑ θ, prior θ * lik θ x

/-- The Bayes posterior weight of `θ` after observing `x`. -/
noncomputable def posterior (prior : Θ → ℝ) (lik : Θ → X → ℝ) (x : X) (θ : Θ) : ℝ :=
  prior θ * lik θ x / marginalLik prior lik x

end ORCore
