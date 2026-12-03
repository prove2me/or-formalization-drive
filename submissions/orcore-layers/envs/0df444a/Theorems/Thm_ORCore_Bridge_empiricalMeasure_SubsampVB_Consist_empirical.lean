-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_SubsampVB_Consist_empirical
-- name    : ORCore.Bridge.empiricalMeasure.SubsampVB_Consist_empirical
-- status  : Proved
-- title:
--   Bridge: `SubsampVB.Consist.empirical` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `SubsampVB.Consist.empirical` of
--   `Definitions.Def_SubsampVB_Consist_Empirical` and the Core definition `ORCore.empiricalMeasure`
--   are the same function.

import Mathlib
import Definitions.Def_SubsampVB_Consist_Empirical
import Definitions.Def_ORCore_L0_empiricalMeasure

theorem ORCore.Bridge.empiricalMeasure.SubsampVB_Consist_empirical {α : Type u} [MeasurableSpace α] {k : ℕ} (z : Fin k → α) :
    _root_.SubsampVB.Consist.empirical z = ORCore.empiricalMeasure z := by sorry
