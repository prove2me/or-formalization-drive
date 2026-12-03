-- Prove2me | solution 1 for ORCore.Bridge.support.LassoDantzig_REConditions_supp

import Mathlib
import Definitions.Def_LassoDantzig_REConditions_RE
import Definitions.Def_ORCore_L0_support

theorem solution {M : ℕ} (x : Fin M → ℝ) :
    _root_.LassoDantzig.REConditions.supp x = ORCore.support x :=
  rfl
