-- Prove2me | solution 1 for ORCore.Bridge.ones.RiskEU_OOSUVar_ones

import Mathlib
import Definitions.Def_RiskEU_OOSUVar_Setting
import Definitions.Def_ORCore_L0_ones

open MeasureTheory ProbabilityTheory Matrix

theorem solution (N : ℕ) :
    _root_.RiskEU.OOSUVar.ones N = ORCore.ones N :=
  rfl
