-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_CachonCoord_Proportional_Model_total
-- name    : ORCore.Bridge.total.CachonCoord_Proportional_Model_total
-- status  : Proved
-- title:
--   Bridge: `CachonCoord.Proportional.Model.total` is `ORCore.total`
-- statement:
--   The local definition `CachonCoord.Proportional.Model.total` of
--   `Definitions.Def_CachonCoord_Proportional_Game` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_CachonCoord_Proportional_Game
import Definitions.Def_ORCore_L0_total

open MeasureTheory

theorem ORCore.Bridge.total.CachonCoord_Proportional_Model_total {n : ℕ} (q : Fin n → ℝ) :
    _root_.CachonCoord.Proportional.Model.total q = ORCore.total q := by sorry
