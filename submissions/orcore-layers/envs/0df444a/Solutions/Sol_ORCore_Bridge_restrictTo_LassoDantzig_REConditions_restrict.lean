-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.LassoDantzig_REConditions_restrict

import Mathlib
import Definitions.Def_LassoDantzig_REConditions_RE
import Definitions.Def_ORCore_L0_restrictTo

theorem solution {M : ℕ} (δ : Fin M → ℝ) (J : Finset (Fin M)) :
    _root_.LassoDantzig.REConditions.restrict δ J = ORCore.restrictTo J δ :=
  rfl
