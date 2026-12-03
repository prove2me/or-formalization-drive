-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.LassoDantzig_Dantzig_euclNorm

import Mathlib
import Definitions.Def_LassoDantzig_Dantzig_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.Dantzig.euclNorm v = ORCore.l2Norm v :=
  rfl
