-- Prove2me | solution 1 for ORCore.Bridge.support.MatousekLP_SparseRecovery_supp

import Mathlib
import Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit
import Definitions.Def_ORCore_L0_support

open Matrix

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.SparseRecovery.supp x = ORCore.support x :=
  rfl
