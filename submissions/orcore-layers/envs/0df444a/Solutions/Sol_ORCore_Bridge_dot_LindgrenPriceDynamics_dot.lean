-- Prove2me | solution 1 for ORCore.Bridge.dot.LindgrenPriceDynamics_dot

import Mathlib
import Definitions.Def_LindgrenPriceDynamics
import Definitions.Def_ORCore_L0_dot

theorem solution {l : ℕ} (x y : Fin l → ℝ) :
    _root_.LindgrenPriceDynamics.dot x y = ORCore.dot x y :=
  rfl
