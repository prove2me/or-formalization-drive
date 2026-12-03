-- Prove2me | solution 1 for ORCore.Bridge.dot.HeldWolfeCrowder_CoreProblem_dualObj

import Mathlib
import Definitions.Def_HeldWolfeCrowder_CoreProblem_Setting
import Definitions.Def_ORCore_L0_dot

open scoped InnerProductSpace
open Filter Topology

theorem solution {ι : Type*} [Fintype ι] (c : ι → ℝ) (y : ι → ℝ) :
    _root_.HeldWolfeCrowder.CoreProblem.dualObj c y = ORCore.dot c y :=
  rfl
