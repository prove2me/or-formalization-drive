-- Prove2me | solution 1 for ORCore.Bridge.restrictions.UnderstandingML_restriction

import Mathlib
import Definitions.Def_UnderstandingML_VC
import Definitions.Def_ORCore_L0_restrictions

open MeasureTheory

theorem solution {X : Type*} (H : Set (X → Bool)) (C : Finset X) :
    _root_.UnderstandingML.restriction H C = ORCore.restrictions H C :=
  rfl
