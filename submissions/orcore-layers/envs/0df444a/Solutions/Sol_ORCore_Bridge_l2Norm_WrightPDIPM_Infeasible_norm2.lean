-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.WrightPDIPM_Infeasible_norm2

import Mathlib
import Definitions.Def_WrightPDIPM_Infeasible_IPF
import Definitions.Def_ORCore_L0_l2Norm

open Matrix Filter

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.Infeasible.norm2 v = ORCore.l2Norm v :=
  rfl
