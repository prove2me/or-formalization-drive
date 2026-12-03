-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.LassoDantzig_Lasso_l1Norm

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {M : ℕ} (δ : Fin M → ℝ) :
    _root_.LassoDantzig.Lasso.l1Norm δ = ORCore.l1Norm δ :=
  rfl
