-- Prove2me | solution 1 for ORCore.Bridge.supVal.BurnInBatch_BatchLPT_dMax

import Mathlib
import Definitions.Def_BurnInBatch_BatchLPT_Model
import Definitions.Def_ORCore_L0_supVal

theorem solution {n : ℕ} (d : Fin n → ℝ) :
    _root_.BurnInBatch.BatchLPT.dMax d = ORCore.supVal d :=
  rfl
