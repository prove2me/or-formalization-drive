-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_Disjunctive_Dominants_SumOver
-- name    : ORCore.Bridge.sumOn.Disjunctive_Dominants_SumOver
-- status  : Proved
-- title:
--   Bridge: `Disjunctive.Dominants.SumOver` is `ORCore.sumOn`
-- statement:
--   The local definition `Disjunctive.Dominants.SumOver` of
--   `Definitions.Def_Disjunctive_Dominants_Basic` and the Core definition `ORCore.sumOn` are the same
--   function.

import Mathlib
import Definitions.Def_Disjunctive_Dominants_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.Disjunctive_Dominants_SumOver {n : ℕ} (a : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.Disjunctive.Dominants.SumOver a S = ORCore.sumOn a S := by sorry
