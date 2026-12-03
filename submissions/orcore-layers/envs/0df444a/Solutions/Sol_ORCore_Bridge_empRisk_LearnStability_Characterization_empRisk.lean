-- Prove2me | solution 1 for ORCore.Bridge.empRisk.LearnStability_Characterization_empRisk

import Mathlib
import Definitions.Def_LearnStability_Characterization_Setting
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory Filter Topology

theorem solution {H Z : Type*} [MeasurableSpace Z] (f : H → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : H) :
    _root_.LearnStability.Characterization.empRisk f S h = ORCore.empRisk f S h :=
  rfl
