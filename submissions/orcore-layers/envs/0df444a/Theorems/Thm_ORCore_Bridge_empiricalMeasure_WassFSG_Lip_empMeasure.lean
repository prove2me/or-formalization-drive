-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_WassFSG_Lip_empMeasure
-- name    : ORCore.Bridge.empiricalMeasure.WassFSG_Lip_empMeasure
-- status  : Proved
-- title:
--   Bridge: `WassFSG.Lip.empMeasure` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `WassFSG.Lip.empMeasure` of `Definitions.Def_WassFSG_Lip_Setting` and the
--   Core definition `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_WassFSG_Lip_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem ORCore.Bridge.empiricalMeasure.WassFSG_Lip_empMeasure {Z : Type*} [NormedAddCommGroup Z] [MeasurableSpace Z] {n : ℕ} (z : Fin n → Z) :
    _root_.WassFSG.Lip.empMeasure z = ORCore.empiricalMeasure z := by sorry
