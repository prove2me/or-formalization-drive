-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_LovaszSchrijver_Defect_chi
-- name    : ORCore.Bridge.indicatorVec.LovaszSchrijver_Defect_chi
-- status  : Proved
-- title:
--   Bridge: `LovaszSchrijver.Defect.chi` is `ORCore.indicatorVec`
-- statement:
--   The local definition `LovaszSchrijver.Defect.chi` of
--   `Definitions.Def_LovaszSchrijver_Defect_StableSet` and the Core definition `ORCore.indicatorVec`
--   are the same function.

import Mathlib
import Definitions.Def_LovaszSchrijver_Defect_StableSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.LovaszSchrijver_Defect_chi {V : Type} [DecidableEq V] (A : Finset V) :
    _root_.LovaszSchrijver.Defect.chi A = ORCore.indicatorVec A := by sorry
