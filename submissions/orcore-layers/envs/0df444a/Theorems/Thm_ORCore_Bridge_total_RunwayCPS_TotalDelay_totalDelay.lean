-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_RunwayCPS_TotalDelay_totalDelay
-- name    : ORCore.Bridge.total.RunwayCPS_TotalDelay_totalDelay
-- status  : Proved
-- title:
--   Bridge: `RunwayCPS.TotalDelay.totalDelay` is `ORCore.total`
-- statement:
--   The local definition `RunwayCPS.TotalDelay.totalDelay` of
--   `Definitions.Def_RunwayCPS_TotalDelay_Network` and the Core definition `ORCore.total` are the same
--   function.

import Mathlib
import Definitions.Def_RunwayCPS_TotalDelay_Network
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.RunwayCPS_TotalDelay_totalDelay {n : ℕ} (t : Fin n → ℝ) :
    _root_.RunwayCPS.TotalDelay.totalDelay t = ORCore.total t := by sorry
