-- Prove2me | solution 1 for ORCore.Bridge.dot.ReflectedBSDE_StoppingControl_dot

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {d : ℕ} (γ z : Fin d → ℝ) :
    _root_.ReflectedBSDE.StoppingControl.dot γ z = ORCore.dot γ z :=
  rfl
