-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.ConvexSDDP_Det_EProper

import Mathlib
import Definitions.Def_ConvexSDDP_Det_Basic
import Definitions.Def_ORCore_L0_IsProperFn

theorem solution {Z : Type*} (g : Z → EReal) :
    _root_.ConvexSDDP.Det.EProper g ↔ ORCore.IsProperFn g :=
  Iff.rfl
