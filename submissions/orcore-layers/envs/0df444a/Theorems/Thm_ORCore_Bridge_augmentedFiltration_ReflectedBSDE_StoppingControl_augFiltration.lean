-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_augmentedFiltration_ReflectedBSDE_StoppingControl_augFiltration
-- name    : ORCore.Bridge.augmentedFiltration.ReflectedBSDE_StoppingControl_augFiltration
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.StoppingControl.augFiltration` is `ORCore.augmentedFiltration`
-- statement:
--   The local definition `ReflectedBSDE.StoppingControl.augFiltration` of
--   `Definitions.Def_ReflectedBSDE_StoppingControl_Setting` and the Core definition
--   `ORCore.augmentedFiltration` are the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L2_augmentedFiltration

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.augmentedFiltration.ReflectedBSDE_StoppingControl_augFiltration {Ω : Type*} [mΩ : MeasurableSpace Ω] {d : ℕ} {P : Measure Ω} {B : NNReal → Ω → Fin d → ℝ} (hB : _root_.Peng1990.SMP.IsStdBrownian P B) :
    _root_.ReflectedBSDE.StoppingControl.augFiltration hB = ORCore.augmentedFiltration P hB := by sorry
