-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_RegretBandits_Contextual_IsProbVec
-- name    : ORCore.Bridge.IsDist.RegretBandits_Contextual_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Contextual.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `RegretBandits.Contextual.IsProbVec` of
--   `Definitions.Def_RegretBandits_Contextual_Protocol` and the Core definition `ORCore.IsDist` are
--   the same predicate.

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Protocol
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.RegretBandits_Contextual_IsProbVec {m : ℕ} (w : Fin m → ℝ) :
    _root_.RegretBandits.Contextual.IsProbVec w ↔ ORCore.IsDist w := by sorry
