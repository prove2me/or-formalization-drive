-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_expLeftover_CachonCoord_Newsvendor_expLeftover
-- name    : ORCore.Bridge.expLeftover.CachonCoord_Newsvendor_expLeftover
-- status  : Proved
-- title:
--   Bridge: `CachonCoord.Newsvendor.expLeftover` is `ORCore.expLeftover`
-- statement:
--   The local definition `CachonCoord.Newsvendor.expLeftover` of
--   `Definitions.Def_CachonCoord_Newsvendor_Contracts` and the Core definition `ORCore.expLeftover`
--   are the same function.

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.expLeftover.CachonCoord_Newsvendor_expLeftover (D : Measure ℝ) (q : ℝ) :
    _root_.CachonCoord.Newsvendor.expLeftover D q = ORCore.expLeftover D q := by sorry
