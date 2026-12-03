-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.GomoryGroup_Rel_euclNorm

import Mathlib
import Definitions.Def_GomoryGroup_Rel_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.GomoryGroup.Rel.euclNorm v = ORCore.l2Norm v :=
  rfl
