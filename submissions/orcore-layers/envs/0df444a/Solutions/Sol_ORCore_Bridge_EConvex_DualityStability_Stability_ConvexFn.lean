-- Prove2me | solution 1 for ORCore.Bridge.EConvex.DualityStability_Stability_ConvexFn

import Mathlib
import Definitions.Def_DualityStability_Stability_ConvexFunction
import Definitions.Def_ORCore_L0_EConvex

theorem solution {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.DualityStability.Stability.ConvexFn f ↔ ORCore.EConvex f :=
  Iff.rfl
