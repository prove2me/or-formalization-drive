-- Prove2me | solution 1 for ORCore.Bridge.EConvex.InertialFB_IFB_IsConvexFn

import Mathlib
import Definitions.Def_InertialFB_IFB_ConvexAnalysis
import Definitions.Def_ORCore_L0_EConvex

open Filter Topology

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (Φ : H → EReal) :
    _root_.InertialFB.IFB.IsConvexFn Φ ↔ ORCore.EConvex Φ :=
  Iff.rfl
