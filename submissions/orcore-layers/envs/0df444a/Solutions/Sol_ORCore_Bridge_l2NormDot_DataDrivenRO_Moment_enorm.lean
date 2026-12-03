-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.DataDrivenRO_Moment_enorm

import Mathlib
import Definitions.Def_DataDrivenRO_Moment_Setting
import Definitions.Def_ORCore_L0_l2NormDot

open MeasureTheory

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.DataDrivenRO.Moment.enorm v = ORCore.l2NormDot v :=
  rfl
