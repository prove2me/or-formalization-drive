-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.InertialFB_IFB_IsProperFn

import Mathlib
import Definitions.Def_InertialFB_IFB_ConvexAnalysis
import Definitions.Def_ORCore_L0_IsProperFn

open Filter Topology

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (Φ : H → EReal) :
    _root_.InertialFB.IFB.IsProperFn Φ ↔ ORCore.IsProperFn Φ :=
  Iff.rfl
