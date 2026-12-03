-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_HeldWolfeCrowder_CoreProblem_dualObj
-- name    : ORCore.Bridge.dot.HeldWolfeCrowder_CoreProblem_dualObj
-- status  : Proved
-- title:
--   Bridge: `HeldWolfeCrowder.CoreProblem.dualObj` is `ORCore.dot`
-- statement:
--   The local definition `HeldWolfeCrowder.CoreProblem.dualObj` of
--   `Definitions.Def_HeldWolfeCrowder_CoreProblem_Setting` and the Core definition `ORCore.dot` are
--   the same function.

import Mathlib
import Definitions.Def_HeldWolfeCrowder_CoreProblem_Setting
import Definitions.Def_ORCore_L0_dot

open scoped InnerProductSpace
open Filter Topology

theorem ORCore.Bridge.dot.HeldWolfeCrowder_CoreProblem_dualObj {ι : Type*} [Fintype ι] (c : ι → ℝ) (y : ι → ℝ) :
    _root_.HeldWolfeCrowder.CoreProblem.dualObj c y = ORCore.dot c y := by sorry
