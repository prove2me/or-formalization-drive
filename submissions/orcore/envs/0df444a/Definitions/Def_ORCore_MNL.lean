-- Graph-refinement submission | Definitions.Def_ORCore_MNL
-- name    : ORCore_MNL
-- status  : Definition
-- title:
--   Multinomial logit choice probabilities and assortment revenue
-- statement:
--   With preference weights $v_j$, no-purchase weight $v_0$ and offer set $S$: product $j \in S$ is
--   chosen with probability $v_j / (v_0 + \sum_{k \in S} v_k)$, no purchase has probability $v_0 /
--   (v_0 + \sum_{k \in S} v_k)$, and the expected revenue with prices $r_j$ is $\sum_{j \in S} r_j
--   P_j(S)$.

import Mathlib

namespace ORCore.MNL

variable {ι : Type*} [DecidableEq ι]

/-- The probability that product `j` is chosen from the offer set `S`. -/
noncomputable def choiceProb (v : ι → ℝ) (v₀ : ℝ) (S : Finset ι) (j : ι) : ℝ :=
  if j ∈ S then v j / (v₀ + ∑ k ∈ S, v k) else 0

/-- The no-purchase probability under the offer set `S`. -/
noncomputable def noPurchaseProb (v : ι → ℝ) (v₀ : ℝ) (S : Finset ι) : ℝ :=
  v₀ / (v₀ + ∑ k ∈ S, v k)

/-- The expected revenue of the offer set `S` with revenues `r`. -/
noncomputable def revenue (r v : ι → ℝ) (v₀ : ℝ) (S : Finset ι) : ℝ :=
  ∑ j ∈ S, r j * choiceProb v v₀ S j

end ORCore.MNL
