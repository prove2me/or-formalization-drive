-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.StochConvexProg_Duality_EProper

import Mathlib
import Definitions.Def_StochConvexProg_Duality_Dual
import Definitions.Def_ORCore_L0_IsProperFn

open MeasureTheory

theorem solution {E : Type*} (φ : E → EReal) :
    _root_.StochConvexProg.Duality.EProper φ ↔ ORCore.IsProperFn φ :=
  Iff.rfl
