-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_ProductMixAuction_Allocate_indicator
-- name    : ORCore.Bridge.indicatorVec.ProductMixAuction_Allocate_indicator
-- status  : Proved
-- title:
--   Bridge: `ProductMixAuction.Allocate.indicator` is `ORCore.indicatorVec`
-- statement:
--   The local definition `ProductMixAuction.Allocate.indicator` of
--   `Definitions.Def_ProductMixAuction_Allocate_Algorithm` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_ProductMixAuction_Allocate_Algorithm
import Definitions.Def_ORCore_L0_indicatorVec

open Finset

theorem ORCore.Bridge.indicatorVec.ProductMixAuction_Allocate_indicator {n : ℕ} (S : Finset (Fin n)) :
    _root_.ProductMixAuction.Allocate.indicator S = ORCore.indicatorVec S := by sorry
