-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.IQCAlg_Main_norm2

import Mathlib
import Definitions.Def_IQCAlg_Main_Setting
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem solution {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.IQCAlg.Main.norm2 v = ORCore.l2NormDot v :=
  rfl
