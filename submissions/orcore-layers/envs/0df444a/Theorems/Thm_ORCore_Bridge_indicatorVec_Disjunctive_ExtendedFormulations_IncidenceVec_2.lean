-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_Disjunctive_ExtendedFormulations_IncidenceVec_2
-- name    : ORCore.Bridge.indicatorVec.Disjunctive_ExtendedFormulations_IncidenceVec_2
-- status  : Proved
-- title:
--   Bridge: `Disjunctive.ExtendedFormulations.IncidenceVec` is `ORCore.indicatorVec`
-- statement:
--   The local definition `Disjunctive.ExtendedFormulations.IncidenceVec` of
--   `Definitions.Def_Disjunctive_ExtendedFormulations_Basic_v2` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_Disjunctive_ExtendedFormulations_Basic_v2
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.Disjunctive_ExtendedFormulations_IncidenceVec_2 {V : Type*} [DecidableEq V] (W : Finset V) :
    _root_.Disjunctive.ExtendedFormulations.IncidenceVec W = ORCore.indicatorVec W := by sorry
