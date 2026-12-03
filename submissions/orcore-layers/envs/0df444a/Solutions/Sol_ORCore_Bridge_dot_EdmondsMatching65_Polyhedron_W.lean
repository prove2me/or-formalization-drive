-- Prove2me | solution 1 for ORCore.Bridge.dot.EdmondsMatching65_Polyhedron_W

import Mathlib
import Definitions.Def_EdmondsMatching65_Polyhedron_MatchingPolyhedron
import Definitions.Def_ORCore_L0_dot

theorem solution {E : Type*} [Fintype E] [DecidableEq E] (c x : E → ℝ) :
    _root_.EdmondsMatching65.Polyhedron.W c x = ORCore.dot c x :=
  rfl
