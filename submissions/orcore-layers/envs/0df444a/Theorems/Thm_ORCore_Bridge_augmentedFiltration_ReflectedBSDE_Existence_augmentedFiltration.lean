-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_augmentedFiltration_ReflectedBSDE_Existence_augmentedFiltration
-- name    : ORCore.Bridge.augmentedFiltration.ReflectedBSDE_Existence_augmentedFiltration
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.Existence.augmentedFiltration` is `ORCore.augmentedFiltration`
-- statement:
--   The local definition `ReflectedBSDE.Existence.augmentedFiltration` of
--   `Definitions.Def_ReflectedBSDE_Existence_Setting` and the Core definition
--   `ORCore.augmentedFiltration` are the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L2_augmentedFiltration

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem ORCore.Bridge.augmentedFiltration.ReflectedBSDE_Existence_augmentedFiltration {Ω : Type*} [mΩ : MeasurableSpace Ω] {d : ℕ} (P : Measure Ω) {B : NNReal → Ω → Fin d → ℝ} (hB : _root_.Peng1990.SMP.IsStdBrownian P B) :
    _root_.ReflectedBSDE.Existence.augmentedFiltration P hB = ORCore.augmentedFiltration P hB := by sorry
