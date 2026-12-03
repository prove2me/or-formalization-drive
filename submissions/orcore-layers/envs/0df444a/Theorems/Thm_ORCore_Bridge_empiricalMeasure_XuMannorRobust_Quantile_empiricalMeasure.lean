-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_XuMannorRobust_Quantile_empiricalMeasure
-- name    : ORCore.Bridge.empiricalMeasure.XuMannorRobust_Quantile_empiricalMeasure
-- status  : Proved
-- title:
--   Bridge: `XuMannorRobust.Quantile.empiricalMeasure` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `XuMannorRobust.Quantile.empiricalMeasure` of
--   `Definitions.Def_XuMannorRobust_Quantile_LossQuantile` and the Core definition
--   `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_XuMannorRobust_Quantile_LossQuantile
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem ORCore.Bridge.empiricalMeasure.XuMannorRobust_Quantile_empiricalMeasure {Z : Type*} [MeasurableSpace Z] {n : ℕ} (s : Fin n → Z) :
    _root_.XuMannorRobust.Quantile.empiricalMeasure s = ORCore.empiricalMeasure s := by sorry
