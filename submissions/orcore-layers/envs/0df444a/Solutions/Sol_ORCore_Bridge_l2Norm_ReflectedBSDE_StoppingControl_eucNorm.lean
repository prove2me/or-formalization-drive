-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ReflectedBSDE_StoppingControl_eucNorm

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.StoppingControl.eucNorm z = ORCore.l2Norm z :=
  rfl
