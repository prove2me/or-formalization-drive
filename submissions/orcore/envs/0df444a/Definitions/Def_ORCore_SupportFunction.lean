-- Graph-refinement submission | Definitions.Def_ORCore_SupportFunction
-- name    : ORCore_SupportFunction
-- status  : Definition
-- title:
--   Support function of a set
-- statement:
--   The support function of a set $S$ in a real inner product space is $\sigma_S(v) = \sup_{x \in S}
--   \langle v, x \rangle$, valued in the extended reals: $-\infty$ for the empty set, $+\infty$ when
--   unbounded.

import Mathlib

open scoped RealInnerProductSpace

namespace ORCore

/-- The support function `σ_S v = ⨆ x ∈ S, ⟪v, x⟫`. -/
noncomputable def supportFn {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (S : Set E) (v : E) : EReal :=
  ⨆ x ∈ S, ((⟪v, x⟫ : ℝ) : EReal)

end ORCore
