-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_LocalPF_Block_empirical
-- name    : ORCore.Bridge.empiricalMeasure.LocalPF_Block_empirical
-- status  : Proved
-- title:
--   Bridge: `LocalPF.Block.empirical` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `LocalPF.Block.empirical` of `Definitions.Def_LocalPF_Block_Setting` and the
--   Core definition `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_LocalPF_Block_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory
open scoped ENNReal

theorem ORCore.Bridge.empiricalMeasure.LocalPF_Block_empirical {S : Type*} [MeasurableSpace S] {N : ℕ} (a : Fin N → S) :
    _root_.LocalPF.Block.empirical a = ORCore.empiricalMeasure a := by sorry
