-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.PolyhedralSOC_Shared_eucNorm

import Mathlib
import Definitions.Def_PolyhedralSOC_Shared_LorentzCone
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {k : ℕ} (y : Fin k → ℝ) :
    _root_.PolyhedralSOC.Shared.eucNorm y = ORCore.l2Norm y :=
  rfl
