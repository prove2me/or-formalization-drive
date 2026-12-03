-- Prove2me | solution 1 for ORCore.Bridge.normSqPoly.ConvexNotSOS_Octonion_normSqPoly

import Mathlib
import Definitions.Def_ConvexNotSOS_Octonion_Forms
import Definitions.Def_ORCore_L0_normSqPoly

open MvPolynomial

theorem solution (σ : Type*) [Fintype σ] :
    _root_.ConvexNotSOS.Octonion.normSqPoly σ = ORCore.normSqPoly σ :=
  rfl
