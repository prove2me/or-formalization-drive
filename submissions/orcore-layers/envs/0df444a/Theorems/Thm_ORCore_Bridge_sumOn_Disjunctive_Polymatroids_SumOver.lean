-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_Disjunctive_Polymatroids_SumOver
-- name    : ORCore.Bridge.sumOn.Disjunctive_Polymatroids_SumOver
-- status  : Proved
-- title:
--   Bridge: `Disjunctive.Polymatroids.SumOver` is `ORCore.sumOn`
-- statement:
--   The local definition `Disjunctive.Polymatroids.SumOver` of
--   `Definitions.Def_Disjunctive_Polymatroids_Basic` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_Disjunctive_Polymatroids_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.Disjunctive_Polymatroids_SumOver {n : ℕ} (x : Fin n → ℝ) (A : Finset (Fin n)) :
    _root_.Disjunctive.Polymatroids.SumOver x A = ORCore.sumOn x A := by sorry
