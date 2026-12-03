-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.CohenLeeSongLP_StochCentralPath_norm2

import Mathlib
import Definitions.Def_CohenLeeSongLP_StochCentralPath_Basic
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.CohenLeeSongLP.StochCentralPath.norm2 v = ORCore.l2Norm v :=
  rfl
