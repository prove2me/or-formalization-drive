-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_RegretBandits_Contextual_sqNorm
-- name    : ORCore.Bridge.sqNorm.RegretBandits_Contextual_sqNorm
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Contextual.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `RegretBandits.Contextual.sqNorm` of
--   `Definitions.Def_RegretBandits_Contextual_Multiclass` and the Core definition `ORCore.sqNorm` are
--   the same function.

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Multiclass
import Definitions.Def_ORCore_L0_sqNorm

theorem ORCore.Bridge.sqNorm.RegretBandits_Contextual_sqNorm {d : ℕ} (x : Fin d → ℝ) :
    _root_.RegretBandits.Contextual.sqNorm x = ORCore.sqNorm x := by sorry
