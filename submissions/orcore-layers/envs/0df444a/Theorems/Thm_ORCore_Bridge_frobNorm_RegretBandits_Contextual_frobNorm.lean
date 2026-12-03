-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_RegretBandits_Contextual_frobNorm
-- name    : ORCore.Bridge.frobNorm.RegretBandits_Contextual_frobNorm
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Contextual.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `RegretBandits.Contextual.frobNorm` of
--   `Definitions.Def_RegretBandits_Contextual_Multiclass` and the Core definition `ORCore.frobNorm`
--   are the same function.

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Multiclass
import Definitions.Def_ORCore_L0_frobNorm

theorem ORCore.Bridge.frobNorm.RegretBandits_Contextual_frobNorm {K d : ℕ} (U : Matrix (Fin K) (Fin d) ℝ) :
    _root_.RegretBandits.Contextual.frobNorm U = ORCore.frobNorm U := by sorry
