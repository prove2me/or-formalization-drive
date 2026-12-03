-- Prove2me | solution 1 for ORCore.Bridge.EConvex.DualityStability_StrongDuality_EpiConvex

import Mathlib
import Definitions.Def_DualityStability_StrongDuality_Program
import Definitions.Def_ORCore_L0_EConvex

theorem solution {X : Type*} [AddCommGroup X] [Module ℝ X] (h : X → EReal) :
    _root_.DualityStability.StrongDuality.EpiConvex h ↔ ORCore.EConvex h :=
  Iff.rfl
