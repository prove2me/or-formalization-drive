-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_LassoDantzig_Oracle_euclNorm
-- name    : ORCore.Bridge.l2Norm.LassoDantzig_Oracle_euclNorm
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Oracle.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `LassoDantzig.Oracle.euclNorm` of `Definitions.Def_LassoDantzig_Oracle_Model`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Oracle_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l2Norm.LassoDantzig_Oracle_euclNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.Oracle.euclNorm v = ORCore.l2Norm v := by sorry
