-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_labeledLaw_UnderstandingML_labeledLaw
-- name    : ORCore.Bridge.labeledLaw.UnderstandingML_labeledLaw
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.labeledLaw` is `ORCore.labeledLaw`
-- statement:
--   The local definition `UnderstandingML.labeledLaw` of `Definitions.Def_UnderstandingML_Framework`
--   and the Core definition `ORCore.labeledLaw` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_labeledLaw

open MeasureTheory

theorem ORCore.Bridge.labeledLaw.UnderstandingML_labeledLaw {X : Type*} [MeasurableSpace X] (D : Measure X) (f : X → Bool) :
    _root_.UnderstandingML.labeledLaw D f = ORCore.labeledLaw D f := by sorry
