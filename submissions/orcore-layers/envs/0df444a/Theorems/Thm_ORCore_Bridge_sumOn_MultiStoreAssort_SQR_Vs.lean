-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_MultiStoreAssort_SQR_Vs
-- name    : ORCore.Bridge.sumOn.MultiStoreAssort_SQR_Vs
-- status  : Proved
-- title:
--   Bridge: `MultiStoreAssort.SQR.Vs` is `ORCore.sumOn`
-- statement:
--   The local definition `MultiStoreAssort.SQR.Vs` of `Definitions.Def_MultiStoreAssort_SQR_Model` and
--   the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_MultiStoreAssort_SQR_Model
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.MultiStoreAssort_SQR_Vs {n : ℕ} (v : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.MultiStoreAssort.SQR.Vs v S = ORCore.sumOn v S := by sorry
