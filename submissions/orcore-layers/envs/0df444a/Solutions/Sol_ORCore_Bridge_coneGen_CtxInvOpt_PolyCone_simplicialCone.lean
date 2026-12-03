-- Prove2me | solution 1 for ORCore.Bridge.coneGen.CtxInvOpt_PolyCone_simplicialCone

import Mathlib
import Definitions.Def_CtxInvOpt_PolyCone_Cones
import Definitions.Def_ORCore_L0_coneGen

theorem solution {m p : ℕ} (g : Fin p → EuclideanSpace ℝ (Fin m)) :
    _root_.CtxInvOpt.PolyCone.simplicialCone g = ORCore.coneGen g :=
  rfl
