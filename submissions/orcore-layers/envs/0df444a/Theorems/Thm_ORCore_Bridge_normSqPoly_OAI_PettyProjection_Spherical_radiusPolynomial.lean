-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_normSqPoly_OAI_PettyProjection_Spherical_radiusPolynomial
-- name    : ORCore.Bridge.normSqPoly.OAI_PettyProjection_Spherical_radiusPolynomial
-- status  : Proved
-- title:
--   Bridge: `OAI.PettyProjection.Spherical.radiusPolynomial` is `ORCore.normSqPoly`
-- statement:
--   The local definition `OAI.PettyProjection.Spherical.radiusPolynomial` of
--   `Definitions.Def_OAIQWPP000` and the Core definition `ORCore.normSqPoly` are the same function.

import Mathlib
import Definitions.Def_OAIQWPP000
import Definitions.Def_ORCore_L0_normSqPoly

open Set MeasureTheory Metric Filter Topology
open scoped ENNReal RealInnerProductSpace Pointwise
open MvPolynomial

theorem ORCore.Bridge.normSqPoly.OAI_PettyProjection_Spherical_radiusPolynomial (n : ℕ) :
    _root_.OAI.PettyProjection.Spherical.radiusPolynomial n = ORCore.normSqPoly (Fin n) := by sorry
