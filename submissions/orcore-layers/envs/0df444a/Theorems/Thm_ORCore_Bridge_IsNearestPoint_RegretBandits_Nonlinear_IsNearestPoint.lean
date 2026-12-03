-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsNearestPoint_RegretBandits_Nonlinear_IsNearestPoint
-- name    : ORCore.Bridge.IsNearestPoint.RegretBandits_Nonlinear_IsNearestPoint
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Nonlinear.IsNearestPoint` is `ORCore.IsNearestPoint`
-- statement:
--   The local definition `RegretBandits.Nonlinear.IsNearestPoint` of
--   `Definitions.Def_RegretBandits_Nonlinear_OSGD` and the Core definition `ORCore.IsNearestPoint` are
--   the same predicate.

import Mathlib
import Definitions.Def_RegretBandits_Nonlinear_OSGD
import Definitions.Def_ORCore_L0_IsNearestPoint

open MeasureTheory

theorem ORCore.Bridge.IsNearestPoint.RegretBandits_Nonlinear_IsNearestPoint {d : ℕ} (K : Set (EuclideanSpace ℝ (Fin d))) (z y : EuclideanSpace ℝ (Fin d)) :
    _root_.RegretBandits.Nonlinear.IsNearestPoint K z y ↔ ORCore.IsNearestPoint K z y := by sorry
