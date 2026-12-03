-- Prove2me | solution 1 for ORCore.Bridge.IsProj.ProjReflGrad_Weak_IsProj

import Mathlib
import Definitions.Def_ProjReflGrad_Weak_Setting
import Definitions.Def_ORCore_L0_IsProj

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (C : Set H) (z p : H) :
    _root_.ProjReflGrad.Weak.IsProj C z p ↔ ORCore.IsProj C z p :=
  Iff.rfl
