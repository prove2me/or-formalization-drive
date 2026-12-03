-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.LocalPF_Block_empirical

import Mathlib
import Definitions.Def_LocalPF_Block_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory
open scoped ENNReal

theorem solution {S : Type*} [MeasurableSpace S] {N : ℕ} (a : Fin N → S) :
    _root_.LocalPF.Block.empirical a = ORCore.empiricalMeasure a :=
  rfl
