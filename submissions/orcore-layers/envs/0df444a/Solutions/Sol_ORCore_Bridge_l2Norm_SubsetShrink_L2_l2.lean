-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.SubsetShrink_L2_l2

import Mathlib
import Definitions.Def_SubsetShrink_L2_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.L2.l2 v = ORCore.l2Norm v :=
  rfl
