-- Prove2me | solution 1 for ORCore.Bridge.IsNearestPoint.RegretBandits_Nonlinear_IsNearestPoint

import Mathlib
import Definitions.Def_RegretBandits_Nonlinear_OSGD
import Definitions.Def_ORCore_L0_IsNearestPoint

open MeasureTheory

theorem solution {d : ℕ} (K : Set (EuclideanSpace ℝ (Fin d))) (z y : EuclideanSpace ℝ (Fin d)) :
    _root_.RegretBandits.Nonlinear.IsNearestPoint K z y ↔ ORCore.IsNearestPoint K z y :=
  Iff.rfl
