-- Graph-refinement submission | Definitions.Def_ORCore_StdNormal
-- name    : ORCore_StdNormal
-- status  : Definition
-- title:
--   Standard normal density and distribution function
-- statement:
--   The density $\varphi$ and the distribution function $\Phi$ of the standard normal law, as the
--   Mathlib objects `gaussianPDFReal 0 1` and `cdf (gaussianReal 0 1)`.

import Mathlib

open ProbabilityTheory

namespace ORCore

/-- The standard normal density `φ`. -/
noncomputable def stdNormalPdf (x : ℝ) : ℝ := gaussianPDFReal 0 1 x

/-- The standard normal distribution function `Φ`. -/
noncomputable def stdNormalCdf (x : ℝ) : ℝ := cdf (gaussianReal 0 1) x

end ORCore
