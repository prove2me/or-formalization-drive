-- Prove2me | solution 1 for ORCore.Bridge.IsNearestPoint.UnderstandingML_IsProjection

import Mathlib
import Definitions.Def_UnderstandingML_SGD
import Definitions.Def_ORCore_L0_IsNearestPoint

open MeasureTheory
open scoped InnerProductSpace

theorem solution {d : ℕ} (H : Set (_root_.UnderstandingML.Vec d)) (w v : _root_.UnderstandingML.Vec d) :
    _root_.UnderstandingML.IsProjection H w v ↔ ORCore.IsNearestPoint H w v :=
  Iff.rfl
