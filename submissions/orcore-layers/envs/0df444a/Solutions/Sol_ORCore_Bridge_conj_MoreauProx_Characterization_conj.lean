-- Prove2me | solution 1 for ORCore.Bridge.conj.MoreauProx_Characterization_conj

import Mathlib
import Definitions.Def_MoreauProx_Characterization_GammaZero
import Definitions.Def_ORCore_L0_conj

open scoped InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : H → EReal) (y : H) :
    _root_.MoreauProx.Characterization.conj f y = ORCore.conj f y :=
  rfl
