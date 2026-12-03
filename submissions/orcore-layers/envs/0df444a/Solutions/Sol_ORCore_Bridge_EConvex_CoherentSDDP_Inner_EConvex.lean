-- Prove2me | solution 1 for ORCore.Bridge.EConvex.CoherentSDDP_Inner_EConvex

import Mathlib
import Definitions.Def_CoherentSDDP_Inner_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem solution {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.CoherentSDDP.Inner.EConvex f ↔ ORCore.EConvex f :=
  Iff.rfl
