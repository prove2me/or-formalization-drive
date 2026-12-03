-- Prove2me | solution 1 for ORCore.Bridge.support.LuoSunLiu_DIP_supp

import Mathlib
import Definitions.Def_LuoSunLiu_DIP_PLB
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory Matrix NNReal

theorem solution {d : ℕ} (a : Fin d → ℝ) :
    _root_.LuoSunLiu.DIP.supp a = ORCore.support a :=
  rfl
