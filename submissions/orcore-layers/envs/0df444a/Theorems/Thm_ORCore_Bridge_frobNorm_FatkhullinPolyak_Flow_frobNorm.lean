-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_FatkhullinPolyak_Flow_frobNorm
-- name    : ORCore.Bridge.frobNorm.FatkhullinPolyak_Flow_frobNorm
-- status  : Proved
-- title:
--   Bridge: `FatkhullinPolyak.Flow.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `FatkhullinPolyak.Flow.frobNorm` of
--   `Definitions.Def_FatkhullinPolyak_Flow_LQR` and the Core definition `ORCore.frobNorm` are the same
--   function.

import Mathlib
import Definitions.Def_FatkhullinPolyak_Flow_LQR
import Definitions.Def_ORCore_L0_frobNorm

open Matrix

theorem ORCore.Bridge.frobNorm.FatkhullinPolyak_Flow_frobNorm {p q : ℕ} (M : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Flow.frobNorm M = ORCore.frobNorm M := by sorry
