-- Prove2me | solution 1 for ORCore.Bridge.IsConvexBody.EntropicBarrier_Universal_IsConvexBody

import Mathlib
import Definitions.Def_EntropicBarrier_Universal_EntropicBarrier
import Definitions.Def_ORCore_L0_IsConvexBody

open scoped RealInnerProductSpace

theorem solution {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) :
    _root_.EntropicBarrier.Universal.IsConvexBody K ↔ ORCore.IsConvexBody K :=
  Iff.rfl
