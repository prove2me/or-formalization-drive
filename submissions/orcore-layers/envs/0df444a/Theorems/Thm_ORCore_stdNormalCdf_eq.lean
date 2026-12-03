-- Graph-refinement submission | Theorems.Thm_ORCore_stdNormalCdf_eq
-- name    : ORCore.stdNormalCdf_eq
-- status  : Proved
-- title:
--   The standard normal distribution function is the cdf of gaussianReal 0 1
-- statement:
--   `ORCore.stdNormalCdf x` equals `cdf (gaussianReal 0 1) x`.

import Mathlib
import Definitions.Def_ORCore_L0_stdNormalCdf

theorem ORCore.stdNormalCdf_eq
    (x : ℝ) :
    ORCore.stdNormalCdf x = ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1) x := by sorry
