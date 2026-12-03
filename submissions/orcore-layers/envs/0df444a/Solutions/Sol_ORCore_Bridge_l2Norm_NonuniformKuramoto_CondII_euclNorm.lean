-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.NonuniformKuramoto_CondII_euclNorm

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Graph
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.NonuniformKuramoto.CondII.euclNorm v = ORCore.l2Norm v :=
  rfl
