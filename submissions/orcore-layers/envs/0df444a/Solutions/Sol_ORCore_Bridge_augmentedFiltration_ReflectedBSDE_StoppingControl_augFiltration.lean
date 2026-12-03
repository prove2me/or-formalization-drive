-- Prove2me | solution 1 for ORCore.Bridge.augmentedFiltration.ReflectedBSDE_StoppingControl_augFiltration

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L2_augmentedFiltration

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {Ω : Type*} [mΩ : MeasurableSpace Ω] {d : ℕ} {P : Measure Ω} {B : NNReal → Ω → Fin d → ℝ} (hB : _root_.Peng1990.SMP.IsStdBrownian P B) :
    _root_.ReflectedBSDE.StoppingControl.augFiltration hB = ORCore.augmentedFiltration P hB :=
  rfl
