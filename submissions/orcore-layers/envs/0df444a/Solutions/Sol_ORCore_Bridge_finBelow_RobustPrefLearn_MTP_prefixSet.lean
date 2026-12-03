-- Prove2me | solution 1 for ORCore.Bridge.finBelow.RobustPrefLearn_MTP_prefixSet

import Mathlib
import Definitions.Def_RobustPrefLearn_MTP_OA
import Definitions.Def_ORCore_L0_finBelow

open scoped ENNReal

theorem solution (K : ℕ) (n : ℕ) :
    _root_.RobustPrefLearn.MTP.prefixSet K n = ORCore.finBelow K n :=
  rfl
