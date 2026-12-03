-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.WassFSG_Lip_empMeasure

import Mathlib
import Definitions.Def_WassFSG_Lip_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem solution {Z : Type*} [NormedAddCommGroup Z] [MeasurableSpace Z] {n : ℕ} (z : Fin n → Z) :
    _root_.WassFSG.Lip.empMeasure z = ORCore.empiricalMeasure z :=
  rfl
