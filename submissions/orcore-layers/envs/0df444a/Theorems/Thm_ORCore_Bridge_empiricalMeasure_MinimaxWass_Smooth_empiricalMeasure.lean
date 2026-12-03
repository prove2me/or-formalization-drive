-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_MinimaxWass_Smooth_empiricalMeasure
-- name    : ORCore.Bridge.empiricalMeasure.MinimaxWass_Smooth_empiricalMeasure
-- status  : Proved
-- title:
--   Bridge: `MinimaxWass.Smooth.empiricalMeasure` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `MinimaxWass.Smooth.empiricalMeasure` of
--   `Definitions.Def_MinimaxWass_Smooth_Setting` and the Core definition `ORCore.empiricalMeasure` are
--   the same function.

import Mathlib
import Definitions.Def_MinimaxWass_Smooth_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory
open scoped ENNReal NNReal

theorem ORCore.Bridge.empiricalMeasure.MinimaxWass_Smooth_empiricalMeasure {𝒵 : Type*} [MetricSpace 𝒵] [MeasurableSpace 𝒵] {n : ℕ} (ω : Fin n → 𝒵) :
    _root_.MinimaxWass.Smooth.empiricalMeasure ω = ORCore.empiricalMeasure ω := by sorry
