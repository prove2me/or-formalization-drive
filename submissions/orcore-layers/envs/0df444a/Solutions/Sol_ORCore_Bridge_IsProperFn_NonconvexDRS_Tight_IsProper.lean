-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.NonconvexDRS_Tight_IsProper

import Mathlib
import Definitions.Def_NonconvexDRS_Tight_Setting
import Definitions.Def_ORCore_L0_IsProperFn

theorem solution {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E] (h : E → EReal) :
    _root_.NonconvexDRS.Tight.IsProper h ↔ ORCore.IsProperFn h :=
  Iff.rfl
