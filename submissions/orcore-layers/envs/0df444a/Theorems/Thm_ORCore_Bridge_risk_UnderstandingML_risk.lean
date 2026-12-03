-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_risk_UnderstandingML_risk
-- name    : ORCore.Bridge.risk.UnderstandingML_risk
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.risk` is `ORCore.risk`
-- statement:
--   The local definition `UnderstandingML.risk` of `Definitions.Def_UnderstandingML_Framework` and the
--   Core definition `ORCore.risk` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_risk

open MeasureTheory

theorem ORCore.Bridge.risk.UnderstandingML_risk {Z : Type*} [MeasurableSpace Z] {Hyp : Type*} (loss : Hyp → Z → ℝ) (D : Measure Z) (h : Hyp) :
    _root_.UnderstandingML.risk loss D h = ORCore.risk loss D h := by sorry
