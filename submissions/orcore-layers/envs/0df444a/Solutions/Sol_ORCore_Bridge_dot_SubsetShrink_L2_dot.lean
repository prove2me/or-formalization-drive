-- Prove2me | solution 1 for ORCore.Bridge.dot.SubsetShrink_L2_dot

import Mathlib
import Definitions.Def_SubsetShrink_L2_Model
import Definitions.Def_ORCore_L0_dot

theorem solution {m : ℕ} (a b : Fin m → ℝ) :
    _root_.SubsetShrink.L2.dot a b = ORCore.dot a b :=
  rfl
