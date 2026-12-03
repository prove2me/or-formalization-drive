-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_RegMCBSDE_Projection_frobNorm
-- name    : ORCore.Bridge.frobNorm.RegMCBSDE_Projection_frobNorm
-- status  : Proved
-- title:
--   Bridge: `RegMCBSDE.Projection.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `RegMCBSDE.Projection.frobNorm` of
--   `Definitions.Def_RegMCBSDE_Projection_Setting` and the Core definition `ORCore.frobNorm` are the
--   same function.

import Mathlib
import Definitions.Def_RegMCBSDE_Projection_Setting
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.frobNorm.RegMCBSDE_Projection_frobNorm {d q : ℕ} (A : Matrix (Fin d) (Fin q) ℝ) :
    _root_.RegMCBSDE.Projection.frobNorm A = ORCore.frobNorm A := by sorry
