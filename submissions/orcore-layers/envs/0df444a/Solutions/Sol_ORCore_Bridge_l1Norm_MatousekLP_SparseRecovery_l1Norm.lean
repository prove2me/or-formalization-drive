-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.MatousekLP_SparseRecovery_l1Norm

import Mathlib
import Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.SparseRecovery.l1Norm x = ORCore.l1Norm x :=
  rfl
