-- Prove2me | solution 1 for ORCore.Bridge.zer.ThreeOpSplitting_Convergence_zer

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_zer

open InnerProductSpace

theorem solution {H : Type*} [Zero H] (M : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.zer M = ORCore.zer M :=
  rfl
