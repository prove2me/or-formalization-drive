-- Prove2me | solution 1 for ORCore.Bridge.IsConvexBody.ConvexOptAlg_CenterGravity_IsConvexBody

import Mathlib
import Definitions.Def_ConvexOptAlg_CenterGravity_Defs
import Definitions.Def_ORCore_L0_IsConvexBody

open MeasureTheory
open scoped InnerProductSpace

theorem solution {n : ℕ} (X : Set (EuclideanSpace ℝ (Fin n))) :
    _root_.ConvexOptAlg.CenterGravity.IsConvexBody X ↔ ORCore.IsConvexBody X :=
  Iff.rfl
