-- Prove2me | solution 1 for ORCore.Bridge.support.LassoDantzig_Lasso_supp

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_support

theorem solution {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Lasso.supp β = ORCore.support β :=
  rfl
