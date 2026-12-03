-- Prove2me | solution 1 for ORCore.Bridge.risk.LearnStability_ERMLOO_risk

import Mathlib
import Definitions.Def_LearnStability_ERMLOO_Setting
import Definitions.Def_ORCore_L0_risk

open MeasureTheory Filter Topology

theorem solution {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) (D : Measure Z) (h : H) :
    _root_.LearnStability.ERMLOO.risk f D h = ORCore.risk f D h :=
  rfl
