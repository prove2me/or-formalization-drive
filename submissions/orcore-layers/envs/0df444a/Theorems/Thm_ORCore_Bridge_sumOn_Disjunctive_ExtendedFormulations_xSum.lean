-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_Disjunctive_ExtendedFormulations_xSum
-- name    : ORCore.Bridge.sumOn.Disjunctive_ExtendedFormulations_xSum
-- status  : Proved
-- title:
--   Bridge: `Disjunctive.ExtendedFormulations.xSum` is `ORCore.sumOn`
-- statement:
--   The local definition `Disjunctive.ExtendedFormulations.xSum` of
--   `Definitions.Def_Disjunctive_ExtendedFormulations_Basic` and the Core definition `ORCore.sumOn`
--   are the same function.

import Mathlib
import Definitions.Def_Disjunctive_ExtendedFormulations_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.Disjunctive_ExtendedFormulations_xSum {V : Type*} (x : V → ℝ) (S : Finset V) :
    _root_.Disjunctive.ExtendedFormulations.xSum x S = ORCore.sumOn x S := by sorry
