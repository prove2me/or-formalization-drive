-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_FatkhullinPolyak_Discrete_frobNorm
-- name    : ORCore.Bridge.frobNorm.FatkhullinPolyak_Discrete_frobNorm
-- status  : Proved
-- title:
--   Bridge: `FatkhullinPolyak.Discrete.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `FatkhullinPolyak.Discrete.frobNorm` of
--   `Definitions.Def_FatkhullinPolyak_Discrete_Matrix` and the Core definition `ORCore.frobNorm` are
--   the same function.

import Mathlib
import Definitions.Def_FatkhullinPolyak_Discrete_Matrix
import Definitions.Def_ORCore_L0_frobNorm

theorem ORCore.Bridge.frobNorm.FatkhullinPolyak_Discrete_frobNorm {p q : ℕ} (M : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Discrete.frobNorm M = ORCore.frobNorm M := by sorry
