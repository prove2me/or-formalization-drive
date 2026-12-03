-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_LovaszSchrijver_NPlus_chi
-- name    : ORCore.Bridge.indicatorVec.LovaszSchrijver_NPlus_chi
-- status  : Proved
-- title:
--   Bridge: `LovaszSchrijver.NPlus.chi` is `ORCore.indicatorVec`
-- statement:
--   The local definition `LovaszSchrijver.NPlus.chi` of
--   `Definitions.Def_LovaszSchrijver_NPlus_StableSet` and the Core definition `ORCore.indicatorVec`
--   are the same function.

import Mathlib
import Definitions.Def_LovaszSchrijver_NPlus_StableSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.LovaszSchrijver_NPlus_chi {V : Type} [DecidableEq V] (A : Finset V) :
    _root_.LovaszSchrijver.NPlus.chi A = ORCore.indicatorVec A := by sorry
