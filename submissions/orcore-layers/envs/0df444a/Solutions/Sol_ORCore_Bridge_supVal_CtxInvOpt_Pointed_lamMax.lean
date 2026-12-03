-- Prove2me | solution 1 for ORCore.Bridge.supVal.CtxInvOpt_Pointed_lamMax

import Mathlib
import Definitions.Def_CtxInvOpt_Pointed_EllCone
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem solution {m : ℕ} (w : Fin m → ℝ) :
    _root_.CtxInvOpt.Pointed.lamMax w = ORCore.supVal w :=
  rfl
