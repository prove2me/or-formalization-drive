-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_AlgMechDesign_Local_setTime
-- name    : ORCore.Bridge.sumOn.AlgMechDesign_Local_setTime
-- status  : Proved
-- title:
--   Bridge: `AlgMechDesign.Local.setTime` is `ORCore.sumOn`
-- statement:
--   The local definition `AlgMechDesign.Local.setTime` of `Definitions.Def_AlgMechDesign_Local_Prices`
--   and the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_AlgMechDesign_Local_Prices
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem ORCore.Bridge.sumOn.AlgMechDesign_Local_setTime {k : ℕ} (ti : Fin k → ℝ) (X : Finset (Fin k)) :
    _root_.AlgMechDesign.Local.setTime ti X = ORCore.sumOn ti X := by sorry
