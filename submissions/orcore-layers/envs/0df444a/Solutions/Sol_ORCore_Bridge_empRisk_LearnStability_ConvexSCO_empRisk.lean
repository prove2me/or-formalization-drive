-- Prove2me | solution 1 for ORCore.Bridge.empRisk.LearnStability_ConvexSCO_empRisk

import Mathlib
import Definitions.Def_LearnStability_ConvexSCO_Setting
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory

theorem solution {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : H) :
    _root_.LearnStability.ConvexSCO.empRisk f S h = ORCore.empRisk f S h :=
  rfl
