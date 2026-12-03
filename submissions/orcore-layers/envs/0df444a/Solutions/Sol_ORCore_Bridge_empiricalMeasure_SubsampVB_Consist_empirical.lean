-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.SubsampVB_Consist_empirical

import Mathlib
import Definitions.Def_SubsampVB_Consist_Empirical
import Definitions.Def_ORCore_L0_empiricalMeasure

theorem solution {α : Type u} [MeasurableSpace α] {k : ℕ} (z : Fin k → α) :
    _root_.SubsampVB.Consist.empirical z = ORCore.empiricalMeasure z :=
  rfl
