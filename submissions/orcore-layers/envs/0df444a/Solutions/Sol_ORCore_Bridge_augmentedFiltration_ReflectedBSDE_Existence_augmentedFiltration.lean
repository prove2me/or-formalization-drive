-- Prove2me | solution 1 for ORCore.Bridge.augmentedFiltration.ReflectedBSDE_Existence_augmentedFiltration

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L2_augmentedFiltration

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem solution {Ω : Type*} [mΩ : MeasurableSpace Ω] {d : ℕ} (P : Measure Ω) {B : NNReal → Ω → Fin d → ℝ} (hB : _root_.Peng1990.SMP.IsStdBrownian P B) :
    _root_.ReflectedBSDE.Existence.augmentedFiltration P hB = ORCore.augmentedFiltration P hB :=
  rfl
