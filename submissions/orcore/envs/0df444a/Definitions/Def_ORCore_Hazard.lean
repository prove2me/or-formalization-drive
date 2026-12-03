-- Graph-refinement submission | Definitions.Def_ORCore_Hazard
-- name    : ORCore_Hazard
-- status  : Definition
-- title:
--   Hazard rate, IFR and IGFR distributions
-- statement:
--   For a distribution with density $f$ and distribution function $F$: the hazard (failure) rate is
--   $f(x)/(1 - F(x))$; the distribution has increasing failure rate (IFR) when the hazard rate is
--   nondecreasing, and increasing generalized failure rate (IGFR) when $x f(x)/(1 - F(x))$ is
--   nondecreasing on $x > 0$.

import Mathlib

namespace ORCore

/-- The hazard rate `f x / (1 - F x)`. -/
noncomputable def hazardRate (f F : ℝ → ℝ) (x : ℝ) : ℝ := f x / (1 - F x)

/-- Increasing failure rate. -/
def IsIFR (f F : ℝ → ℝ) : Prop := Monotone (hazardRate f F)

/-- Increasing generalized failure rate. -/
def IsIGFR (f F : ℝ → ℝ) : Prop := MonotoneOn (fun x => x * hazardRate f F x) (Set.Ioi 0)

end ORCore
