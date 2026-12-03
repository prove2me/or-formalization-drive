-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.GloriaOtto_Variance_sqNorm

import Mathlib
import Definitions.Def_GloriaOtto_Variance_Setup
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.GloriaOtto.Variance.sqNorm v = ORCore.sqNorm v :=
  rfl
