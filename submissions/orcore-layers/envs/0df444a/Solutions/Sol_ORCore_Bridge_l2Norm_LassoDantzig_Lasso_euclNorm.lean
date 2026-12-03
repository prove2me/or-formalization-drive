-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.LassoDantzig_Lasso_euclNorm

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {k : ℕ} (v : Fin k → ℝ) :
    _root_.LassoDantzig.Lasso.euclNorm v = ORCore.l2Norm v :=
  rfl
