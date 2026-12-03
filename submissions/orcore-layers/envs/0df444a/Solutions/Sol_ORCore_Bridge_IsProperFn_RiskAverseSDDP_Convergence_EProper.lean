-- Prove2me | solution 1 for ORCore.Bridge.IsProperFn.RiskAverseSDDP_Convergence_EProper

import Mathlib
import Definitions.Def_RiskAverseSDDP_Convergence_Basic
import Definitions.Def_ORCore_L0_IsProperFn

theorem solution {Z : Type*} (g : Z → EReal) :
    _root_.RiskAverseSDDP.Convergence.EProper g ↔ ORCore.IsProperFn g :=
  Iff.rfl
