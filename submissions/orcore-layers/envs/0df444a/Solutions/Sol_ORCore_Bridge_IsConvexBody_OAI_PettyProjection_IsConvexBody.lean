-- Prove2me | solution 1 for ORCore.Bridge.IsConvexBody.OAI_PettyProjection_IsConvexBody

import Mathlib
import Definitions.Def_PettyProjectionVolume
import Definitions.Def_ORCore_L0_IsConvexBody

open Set MeasureTheory
open scoped RealInnerProductSpace

theorem solution {n : ℕ} (K : Set (_root_.OAI.PettyProjection.Space n)) :
    _root_.OAI.PettyProjection.IsConvexBody K ↔ ORCore.IsConvexBody K :=
  Iff.rfl
