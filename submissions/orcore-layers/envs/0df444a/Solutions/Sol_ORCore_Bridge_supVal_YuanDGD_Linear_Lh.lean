-- Prove2me | solution 1 for ORCore.Bridge.supVal.YuanDGD_Linear_Lh

import Mathlib
import Definitions.Def_YuanDGD_Linear_Setting
import Definitions.Def_ORCore_L0_supVal

open scoped InnerProductSpace
open Matrix

theorem solution {n : ℕ} (Lf : Fin n → ℝ) :
    _root_.YuanDGD.Linear.Lh Lf = ORCore.supVal Lf :=
  rfl
