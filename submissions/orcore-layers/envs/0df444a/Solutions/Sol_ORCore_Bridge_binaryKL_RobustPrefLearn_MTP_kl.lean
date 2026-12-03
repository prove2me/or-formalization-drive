-- Prove2me | solution 1 for ORCore.Bridge.binaryKL.RobustPrefLearn_MTP_kl

import Mathlib
import Definitions.Def_RobustPrefLearn_MTP_Model
import Definitions.Def_ORCore_L0_binaryKL

open scoped ENNReal

theorem solution (x y : ℝ) :
    _root_.RobustPrefLearn.MTP.kl x y = ORCore.binaryKL x y :=
  rfl
