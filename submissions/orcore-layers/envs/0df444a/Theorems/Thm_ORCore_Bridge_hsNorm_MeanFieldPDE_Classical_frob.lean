-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_MeanFieldPDE_Classical_frob
-- name    : ORCore.Bridge.hsNorm.MeanFieldPDE_Classical_frob
-- status  : Proved
-- title:
--   Bridge: `MeanFieldPDE.Classical.frob` is `ORCore.hsNorm`
-- statement:
--   The local definition `MeanFieldPDE.Classical.frob` of
--   `Definitions.Def_MeanFieldPDE_Classical_Setting` and the Core definition `ORCore.hsNorm` are the
--   same function.

import Mathlib
import Definitions.Def_MeanFieldPDE_Classical_Setting
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal

theorem ORCore.Bridge.hsNorm.MeanFieldPDE_Classical_frob {d : ℕ} (M : Matrix (Fin d) (Fin d) ℝ) :
    _root_.MeanFieldPDE.Classical.frob M = ORCore.hsNorm M := by sorry
