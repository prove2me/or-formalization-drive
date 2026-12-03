-- Prove2me | solution 1 for ORCore.Bridge.opSum.ThreeOpSplitting_Accel_opSum

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_opSum

open InnerProductSpace

theorem solution {H : Type*} [Add H] (A B : H → Set H) (C : H → H) :
    _root_.ThreeOpSplitting.Accel.opSum A B C = ORCore.opSum A B C :=
  rfl
