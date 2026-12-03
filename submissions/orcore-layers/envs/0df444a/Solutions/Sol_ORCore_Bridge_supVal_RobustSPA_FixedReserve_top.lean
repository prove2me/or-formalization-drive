-- Prove2me | solution 1 for ORCore.Bridge.supVal.RobustSPA_FixedReserve_top

import Mathlib
import Definitions.Def_RobustSPA_FixedReserve_Setting
import Definitions.Def_ORCore_L0_supVal

open MeasureTheory
open scoped Classical

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.RobustSPA.FixedReserve.top v = ORCore.supVal v :=
  rfl
