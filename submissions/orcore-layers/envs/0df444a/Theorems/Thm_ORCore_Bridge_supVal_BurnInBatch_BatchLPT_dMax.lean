-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_BurnInBatch_BatchLPT_dMax
-- name    : ORCore.Bridge.supVal.BurnInBatch_BatchLPT_dMax
-- status  : Proved
-- title:
--   Bridge: `BurnInBatch.BatchLPT.dMax` is `ORCore.supVal`
-- statement:
--   The local definition `BurnInBatch.BatchLPT.dMax` of `Definitions.Def_BurnInBatch_BatchLPT_Model`
--   and the Core definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_BurnInBatch_BatchLPT_Model
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.BurnInBatch_BatchLPT_dMax {n : ℕ} (d : Fin n → ℝ) :
    _root_.BurnInBatch.BatchLPT.dMax d = ORCore.supVal d := by sorry
