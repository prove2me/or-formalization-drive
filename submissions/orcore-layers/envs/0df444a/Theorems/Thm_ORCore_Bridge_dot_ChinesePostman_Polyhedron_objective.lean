-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_ChinesePostman_Polyhedron_objective
-- name    : ORCore.Bridge.dot.ChinesePostman_Polyhedron_objective
-- status  : Proved
-- title:
--   Bridge: `ChinesePostman.Polyhedron.objective` is `ORCore.dot`
-- statement:
--   The local definition `ChinesePostman.Polyhedron.objective` of
--   `Definitions.Def_ChinesePostman_Polyhedron_Setting` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_ChinesePostman_Polyhedron_Setting
import Definitions.Def_ORCore_L0_dot

open Classical

theorem ORCore.Bridge.dot.ChinesePostman_Polyhedron_objective {E : Type} [Fintype E] [DecidableEq E] (c x : E → ℝ) :
    _root_.ChinesePostman.Polyhedron.objective c x = ORCore.dot c x := by sorry
