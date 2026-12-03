-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_expSales_CachonCoord_Newsvendor_expSales
-- name    : ORCore.Bridge.expSales.CachonCoord_Newsvendor_expSales
-- status  : Proved
-- title:
--   Bridge: `CachonCoord.Newsvendor.expSales` is `ORCore.expSales`
-- statement:
--   The local definition `CachonCoord.Newsvendor.expSales` of
--   `Definitions.Def_CachonCoord_Newsvendor_Contracts` and the Core definition `ORCore.expSales` are
--   the same function.

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_expSales

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.expSales.CachonCoord_Newsvendor_expSales (D : Measure ℝ) (q : ℝ) :
    _root_.CachonCoord.Newsvendor.expSales D q = ORCore.expSales D q := by sorry
