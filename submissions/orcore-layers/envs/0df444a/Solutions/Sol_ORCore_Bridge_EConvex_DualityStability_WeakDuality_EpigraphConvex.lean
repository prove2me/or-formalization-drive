-- Prove2me | solution 1 for ORCore.Bridge.EConvex.DualityStability_WeakDuality_EpigraphConvex

import Mathlib
import Definitions.Def_DualityStability_WeakDuality_ConvexFunctions
import Definitions.Def_ORCore_L0_EConvex

theorem solution {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.DualityStability.WeakDuality.EpigraphConvex f ↔ ORCore.EConvex f :=
  Iff.rfl
