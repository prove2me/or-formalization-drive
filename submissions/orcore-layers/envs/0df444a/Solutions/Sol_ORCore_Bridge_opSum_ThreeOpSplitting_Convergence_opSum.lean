-- Prove2me | solution 1 for ORCore.Bridge.opSum.ThreeOpSplitting_Convergence_opSum

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_opSum

open InnerProductSpace

theorem solution {H : Type*} [Add H] (A B : H → Set H) (C : H → H) :
    _root_.ThreeOpSplitting.Convergence.opSum A B C = ORCore.opSum A B C :=
  rfl
