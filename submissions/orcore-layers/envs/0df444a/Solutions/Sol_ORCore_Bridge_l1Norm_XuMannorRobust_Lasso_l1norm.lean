-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.XuMannorRobust_Lasso_l1norm

import Mathlib
import Definitions.Def_XuMannorRobust_Lasso_LassoFormulation
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {m : ℕ} (w : Fin m → ℝ) :
    _root_.XuMannorRobust.Lasso.l1norm w = ORCore.l1Norm w :=
  rfl
