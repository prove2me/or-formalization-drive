-- Prove2me | solution 1 for ORCore.Bridge.risk.LearnStability_ConvexSCO_risk

import Mathlib
import Definitions.Def_LearnStability_ConvexSCO_Setting
import Definitions.Def_ORCore_L0_risk

open MeasureTheory

theorem solution {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) (D : Measure Z) (h : H) :
    _root_.LearnStability.ConvexSCO.risk f D h = ORCore.risk f D h :=
  rfl
