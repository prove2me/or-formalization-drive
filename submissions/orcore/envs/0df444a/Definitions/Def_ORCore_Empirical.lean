-- Graph-refinement submission | Definitions.Def_ORCore_Empirical
-- name    : ORCore_Empirical
-- status  : Definition
-- title:
--   Empirical mean of a finite sample
-- statement:
--   For a real sample $x_1,\dots,x_n$ the empirical mean is $\frac1n\sum_i x_i$. The empirical measure
--   of a sample is `WassersteinDRO.Duality.empiricalDistribution`, which is already shared by several
--   works.

import Mathlib

namespace ORCore

/-- The empirical mean `(∑ i, x i) / n` of a real sample. -/
noncomputable def empMean {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

end ORCore
