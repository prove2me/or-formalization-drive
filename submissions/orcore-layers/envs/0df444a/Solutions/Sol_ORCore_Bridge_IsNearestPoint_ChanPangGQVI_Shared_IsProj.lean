-- Prove2me | solution 1 for ORCore.Bridge.IsNearestPoint.ChanPangGQVI_Shared_IsProj

import Mathlib
import Definitions.Def_ChanPangGQVI_Shared_Projection
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem solution {n : ℕ} (S : Set (EuclideanSpace ℝ (Fin n))) (z p : EuclideanSpace ℝ (Fin n)) :
    _root_.ChanPangGQVI.Shared.IsProj S z p ↔ ORCore.IsNearestPoint S z p :=
  Iff.rfl
