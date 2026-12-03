-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.KLTNuclear_Lasso_l1Norm

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l1Norm z = ORCore.l1Norm z :=
  rfl
