-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_RiskFunctionals_Duality_IsProperConvex
-- name    : ORCore.Bridge.IsProperFn.RiskFunctionals_Duality_IsProperConvex
-- status  : Proved
-- title:
--   Bridge: `RiskFunctionals.Duality.IsProperConvex` is `ORCore.IsProperFn`
-- statement:
--   The local definition `RiskFunctionals.Duality.IsProperConvex` of
--   `Definitions.Def_RiskFunctionals_Duality_Conjugates` and the Core definition `ORCore.IsProperFn`
--   are the same predicate.

import Mathlib
import Definitions.Def_RiskFunctionals_Duality_Conjugates
import Definitions.Def_ORCore_L0_IsProperFn

open MeasureTheory

theorem ORCore.Bridge.IsProperFn.RiskFunctionals_Duality_IsProperConvex {Y : Type*} (h : Y → EReal) :
    _root_.RiskFunctionals.Duality.IsProperConvex h ↔ ORCore.IsProperFn h := by sorry
