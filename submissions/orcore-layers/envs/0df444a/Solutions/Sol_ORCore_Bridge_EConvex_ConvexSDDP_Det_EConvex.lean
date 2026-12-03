-- Prove2me | solution 1 for ORCore.Bridge.EConvex.ConvexSDDP_Det_EConvex

import Mathlib
import Definitions.Def_ConvexSDDP_Det_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem solution {Z : Type*} [AddCommGroup Z] [Module ℝ Z] (g : Z → EReal) :
    _root_.ConvexSDDP.Det.EConvex g ↔ ORCore.EConvex g :=
  Iff.rfl
