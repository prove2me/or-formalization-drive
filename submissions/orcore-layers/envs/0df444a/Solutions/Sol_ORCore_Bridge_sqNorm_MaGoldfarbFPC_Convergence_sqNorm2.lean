-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.MaGoldfarbFPC_Convergence_sqNorm2

import Mathlib
import Definitions.Def_MaGoldfarbFPC_Convergence_Basic
import Definitions.Def_ORCore_L0_sqNorm

theorem solution {p : ℕ} (v : Fin p → ℝ) :
    _root_.MaGoldfarbFPC.Convergence.sqNorm2 v = ORCore.sqNorm v :=
  rfl
