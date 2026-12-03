-- Prove2me | solution 1 for ORCore.stdNormalCdf_eq

import Mathlib
import Definitions.Def_ORCore_L0_stdNormalCdf

theorem solution
    (x : ℝ) :
    ORCore.stdNormalCdf x = ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1) x :=
  rfl
