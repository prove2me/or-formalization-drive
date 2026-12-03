-- Prove2me | solution 1 for ORCore.Bridge.support.KLTNuclear_Lasso_supp

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_support

theorem solution {p : ℕ} (β : Fin p → ℝ) :
    _root_.KLTNuclear.Lasso.supp β = ORCore.support β :=
  rfl
