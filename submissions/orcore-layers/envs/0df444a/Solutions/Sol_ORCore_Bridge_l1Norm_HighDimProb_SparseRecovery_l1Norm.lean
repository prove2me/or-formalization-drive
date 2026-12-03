-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.HighDimProb_SparseRecovery_l1Norm

import Mathlib
import Definitions.Def_HighDimProb_SparseRecovery_L1Norm
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.HighDimProb.SparseRecovery.l1Norm v = ORCore.l1Norm v :=
  rfl
