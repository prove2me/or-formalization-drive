-- Prove2me | solution 1 for ORCore.Bridge.normSqPoly.OAI_PettyProjection_Spherical_radiusPolynomial

import Mathlib
import Definitions.Def_OAIQWPP000
import Definitions.Def_ORCore_L0_normSqPoly

open Set MeasureTheory Metric Filter Topology
open scoped ENNReal RealInnerProductSpace Pointwise
open MvPolynomial

theorem solution (n : ℕ) :
    _root_.OAI.PettyProjection.Spherical.radiusPolynomial n = ORCore.normSqPoly (Fin n) :=
  rfl
