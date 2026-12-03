-- Prove2me | solution 1 for ORCore.Bridge.l2NormOfSq.KLTNuclear_Lasso_l2Norm

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L1_l2NormOfSq

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l2Norm z = ORCore.l2NormOfSq z :=
  rfl
