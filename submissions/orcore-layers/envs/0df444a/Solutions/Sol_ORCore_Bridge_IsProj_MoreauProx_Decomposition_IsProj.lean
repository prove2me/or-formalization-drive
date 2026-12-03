-- Prove2me | solution 1 for ORCore.Bridge.IsProj.MoreauProx_Decomposition_IsProj

import Mathlib
import Definitions.Def_MoreauProx_Decomposition_Cones
import Definitions.Def_ORCore_L0_IsProj

open scoped InnerProductSpace

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (C : Set H) (z x : H) :
    _root_.MoreauProx.Decomposition.IsProj C z x ↔ ORCore.IsProj C z x :=
  Iff.rfl
