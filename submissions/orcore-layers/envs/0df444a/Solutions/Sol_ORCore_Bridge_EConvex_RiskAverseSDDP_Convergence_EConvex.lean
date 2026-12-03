-- Prove2me | solution 1 for ORCore.Bridge.EConvex.RiskAverseSDDP_Convergence_EConvex

import Mathlib
import Definitions.Def_RiskAverseSDDP_Convergence_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem solution {Z : Type*} [AddCommGroup Z] [Module ℝ Z] (g : Z → EReal) :
    _root_.RiskAverseSDDP.Convergence.EConvex g ↔ ORCore.EConvex g :=
  Iff.rfl
