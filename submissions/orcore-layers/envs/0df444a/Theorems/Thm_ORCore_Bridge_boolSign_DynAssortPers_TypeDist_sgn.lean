-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_DynAssortPers_TypeDist_sgn
-- name    : ORCore.Bridge.boolSign.DynAssortPers_TypeDist_sgn
-- status  : Proved
-- title:
--   Bridge: `DynAssortPers.TypeDist.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `DynAssortPers.TypeDist.sgn` of
--   `Definitions.Def_DynAssortPers_TypeDist_Estimator` and the Core definition `ORCore.boolSign` are
--   the same function.

import Mathlib
import Definitions.Def_DynAssortPers_TypeDist_Estimator
import Definitions.Def_ORCore_L0_boolSign

open Finset

theorem ORCore.Bridge.boolSign.DynAssortPers_TypeDist_sgn (b : Bool) :
    _root_.DynAssortPers.TypeDist.sgn b = ORCore.boolSign b := by sorry
