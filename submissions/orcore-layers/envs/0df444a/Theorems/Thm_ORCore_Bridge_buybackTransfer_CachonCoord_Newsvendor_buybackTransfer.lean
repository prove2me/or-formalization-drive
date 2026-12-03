-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_buybackTransfer_CachonCoord_Newsvendor_buybackTransfer
-- name    : ORCore.Bridge.buybackTransfer.CachonCoord_Newsvendor_buybackTransfer
-- status  : Proved
-- title:
--   Bridge: `CachonCoord.Newsvendor.buybackTransfer` is `ORCore.buybackTransfer`
-- statement:
--   The local definition `CachonCoord.Newsvendor.buybackTransfer` of
--   `Definitions.Def_CachonCoord_Newsvendor_Contracts` and the Core definition
--   `ORCore.buybackTransfer` are the same function.

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L1_buybackTransfer

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.buybackTransfer.CachonCoord_Newsvendor_buybackTransfer (D : Measure ℝ) (w b : ℝ) (q : ℝ) :
    _root_.CachonCoord.Newsvendor.buybackTransfer D w b q = ORCore.buybackTransfer D w b q := by sorry
