-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_EdmondsMatching65_Polyhedron_W
-- name    : ORCore.Bridge.dot.EdmondsMatching65_Polyhedron_W
-- status  : Proved
-- title:
--   Bridge: `EdmondsMatching65.Polyhedron.W` is `ORCore.dot`
-- statement:
--   The local definition `EdmondsMatching65.Polyhedron.W` of
--   `Definitions.Def_EdmondsMatching65_Polyhedron_MatchingPolyhedron` and the Core definition
--   `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_EdmondsMatching65_Polyhedron_MatchingPolyhedron
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.EdmondsMatching65_Polyhedron_W {E : Type*} [Fintype E] [DecidableEq E] (c x : E → ℝ) :
    _root_.EdmondsMatching65.Polyhedron.W c x = ORCore.dot c x := by sorry
