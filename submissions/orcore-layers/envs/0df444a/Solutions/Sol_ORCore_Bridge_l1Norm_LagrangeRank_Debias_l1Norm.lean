-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.LagrangeRank_Debias_l1Norm

import Mathlib
import Definitions.Def_LagrangeRank_Debias_Setting
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory Matrix

theorem solution {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.LagrangeRank.Debias.l1Norm v = ORCore.l1Norm v :=
  rfl
