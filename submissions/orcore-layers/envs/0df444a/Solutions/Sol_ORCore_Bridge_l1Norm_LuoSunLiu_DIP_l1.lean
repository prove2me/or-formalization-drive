-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.LuoSunLiu_DIP_l1

import Mathlib
import Definitions.Def_LuoSunLiu_DIP_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.LuoSunLiu.DIP.l1 v = ORCore.l1Norm v :=
  rfl
