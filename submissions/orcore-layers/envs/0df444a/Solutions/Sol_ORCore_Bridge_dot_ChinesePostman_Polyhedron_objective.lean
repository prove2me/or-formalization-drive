-- Prove2me | solution 1 for ORCore.Bridge.dot.ChinesePostman_Polyhedron_objective

import Mathlib
import Definitions.Def_ChinesePostman_Polyhedron_Setting
import Definitions.Def_ORCore_L0_dot

open Classical

theorem solution {E : Type} [Fintype E] [DecidableEq E] (c x : E → ℝ) :
    _root_.ChinesePostman.Polyhedron.objective c x = ORCore.dot c x :=
  rfl
