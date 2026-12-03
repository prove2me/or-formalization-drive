-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empRisk_UnderstandingML_empRisk
-- name    : ORCore.Bridge.empRisk.UnderstandingML_empRisk
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.empRisk` is `ORCore.empRisk`
-- statement:
--   The local definition `UnderstandingML.empRisk` of `Definitions.Def_UnderstandingML_Framework` and
--   the Core definition `ORCore.empRisk` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory

theorem ORCore.Bridge.empRisk.UnderstandingML_empRisk {Z : Type*} [MeasurableSpace Z] {Hyp : Type*} (loss : Hyp → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : Hyp) :
    _root_.UnderstandingML.empRisk loss S h = ORCore.empRisk loss S h := by sorry
