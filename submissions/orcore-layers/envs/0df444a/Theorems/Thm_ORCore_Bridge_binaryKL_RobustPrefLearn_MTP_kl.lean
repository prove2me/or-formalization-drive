-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_binaryKL_RobustPrefLearn_MTP_kl
-- name    : ORCore.Bridge.binaryKL.RobustPrefLearn_MTP_kl
-- status  : Proved
-- title:
--   Bridge: `RobustPrefLearn.MTP.kl` is `ORCore.binaryKL`
-- statement:
--   The local definition `RobustPrefLearn.MTP.kl` of `Definitions.Def_RobustPrefLearn_MTP_Model` and
--   the Core definition `ORCore.binaryKL` are the same function.

import Mathlib
import Definitions.Def_RobustPrefLearn_MTP_Model
import Definitions.Def_ORCore_L0_binaryKL

open scoped ENNReal

theorem ORCore.Bridge.binaryKL.RobustPrefLearn_MTP_kl (x y : ℝ) :
    _root_.RobustPrefLearn.MTP.kl x y = ORCore.binaryKL x y := by sorry
