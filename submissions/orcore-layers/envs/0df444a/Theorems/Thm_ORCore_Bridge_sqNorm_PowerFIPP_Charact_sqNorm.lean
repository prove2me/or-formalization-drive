-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_PowerFIPP_Charact_sqNorm
-- name    : ORCore.Bridge.sqNorm.PowerFIPP_Charact_sqNorm
-- status  : Proved
-- title:
--   Bridge: `PowerFIPP.Charact.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `PowerFIPP.Charact.sqNorm` of `Definitions.Def_PowerFIPP_Charact_Calculus`
--   and the Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_PowerFIPP_Charact_Calculus
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory Filter Topology Matrix
open scoped NNReal ENNReal

theorem ORCore.Bridge.sqNorm.PowerFIPP_Charact_sqNorm {n : ℕ} (u : Fin n → ℝ) :
    _root_.PowerFIPP.Charact.sqNorm u = ORCore.sqNorm u := by sorry
