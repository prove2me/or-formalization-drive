-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.KLTNuclear_Lasso_l2NormSq

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_sqNorm

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l2NormSq z = ORCore.sqNorm z :=
  rfl
