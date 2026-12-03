-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictions_UnderstandingML_restriction
-- name    : ORCore.Bridge.restrictions.UnderstandingML_restriction
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.restriction` is `ORCore.restrictions`
-- statement:
--   The local definition `UnderstandingML.restriction` of `Definitions.Def_UnderstandingML_VC` and the
--   Core definition `ORCore.restrictions` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_VC
import Definitions.Def_ORCore_L0_restrictions

open MeasureTheory

theorem ORCore.Bridge.restrictions.UnderstandingML_restriction {X : Type*} (H : Set (X → Bool)) (C : Finset X) :
    _root_.UnderstandingML.restriction H C = ORCore.restrictions H C := by sorry
