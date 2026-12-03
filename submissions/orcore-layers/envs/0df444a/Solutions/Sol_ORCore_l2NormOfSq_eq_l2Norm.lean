-- Prove2me | solution 1 for ORCore.l2NormOfSq_eq_l2Norm

import Mathlib
import Definitions.Def_ORCore_L1_l2NormOfSq
import Definitions.Def_ORCore_L0_l2Norm

theorem solution
    {n : ℕ} (x : Fin n → ℝ) :
    ORCore.l2NormOfSq x = ORCore.l2Norm x :=
  rfl
