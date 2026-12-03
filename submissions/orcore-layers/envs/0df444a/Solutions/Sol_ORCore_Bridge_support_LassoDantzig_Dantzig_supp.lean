-- Prove2me | solution 1 for ORCore.Bridge.support.LassoDantzig_Dantzig_supp

import Mathlib
import Definitions.Def_LassoDantzig_Dantzig_Model
import Definitions.Def_ORCore_L0_support

theorem solution {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Dantzig.supp β = ORCore.support β :=
  rfl
