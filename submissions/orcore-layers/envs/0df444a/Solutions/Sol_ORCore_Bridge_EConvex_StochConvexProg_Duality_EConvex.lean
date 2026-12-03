-- Prove2me | solution 1 for ORCore.Bridge.EConvex.StochConvexProg_Duality_EConvex

import Mathlib
import Definitions.Def_StochConvexProg_Duality_Dual
import Definitions.Def_ORCore_L0_EConvex

open MeasureTheory

theorem solution {E : Type*} [AddCommGroup E] [Module ℝ E] (φ : E → EReal) :
    _root_.StochConvexProg.Duality.EConvex φ ↔ ORCore.EConvex φ :=
  Iff.rfl
