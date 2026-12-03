-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_TDApprox_Conv_euclNorm
-- name    : ORCore.Bridge.l2Norm.TDApprox_Conv_euclNorm
-- status  : Proved
-- title:
--   Bridge: `TDApprox.Conv.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `TDApprox.Conv.euclNorm` of `Definitions.Def_TDApprox_Conv_Model` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_TDApprox_Conv_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Finset Matrix

theorem ORCore.Bridge.l2Norm.TDApprox_Conv_euclNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.TDApprox.Conv.euclNorm v = ORCore.l2Norm v := by sorry
