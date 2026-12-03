-- Prove2me | solution 1 for ORCore.Bridge.conj.MoreauProx_Decomposition_conj

import Mathlib
import Definitions.Def_MoreauProx_Decomposition_ConvexDuality
import Definitions.Def_ORCore_L0_conj

open scoped InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : H → EReal) (y : H) :
    _root_.MoreauProx.Decomposition.conj f y = ORCore.conj f y :=
  rfl
