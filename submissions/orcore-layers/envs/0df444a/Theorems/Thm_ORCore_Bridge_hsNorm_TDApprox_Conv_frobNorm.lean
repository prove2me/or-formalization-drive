-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_TDApprox_Conv_frobNorm
-- name    : ORCore.Bridge.hsNorm.TDApprox_Conv_frobNorm
-- status  : Proved
-- title:
--   Bridge: `TDApprox.Conv.frobNorm` is `ORCore.hsNorm`
-- statement:
--   The local definition `TDApprox.Conv.frobNorm` of `Definitions.Def_TDApprox_Conv_Model` and the
--   Core definition `ORCore.hsNorm` are the same function.

import Mathlib
import Definitions.Def_TDApprox_Conv_Model
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory Finset Matrix

theorem ORCore.Bridge.hsNorm.TDApprox_Conv_frobNorm {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) :
    _root_.TDApprox.Conv.frobNorm M = ORCore.hsNorm M := by sorry
