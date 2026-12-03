-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.PolyhedralSOC_Sandwich_eucNorm

import Mathlib
import Definitions.Def_PolyhedralSOC_Sandwich_CQP
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {k : ℕ} (y : Fin k → ℝ) :
    _root_.PolyhedralSOC.Sandwich.eucNorm y = ORCore.l2Norm y :=
  rfl
