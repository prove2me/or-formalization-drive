-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.ManyServerQED_Scheduling_l1norm

import Mathlib
import Definitions.Def_ManyServerQED_Scheduling_Diffusion
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {k : ℕ} (x : Fin k → ℝ) :
    _root_.ManyServerQED.Scheduling.l1norm x = ORCore.l1Norm x :=
  rfl
