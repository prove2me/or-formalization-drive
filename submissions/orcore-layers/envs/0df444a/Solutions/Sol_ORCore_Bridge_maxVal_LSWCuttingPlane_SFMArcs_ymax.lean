-- Prove2me | solution 1 for ORCore.Bridge.maxVal.LSWCuttingPlane_SFMArcs_ymax

import Mathlib
import Definitions.Def_LSWCuttingPlane_SFMArcs_Setting
import Definitions.Def_ORCore_L0_maxVal

open Finset

theorem solution {n : ℕ} [NeZero n] (y : Fin n → ℝ) :
    _root_.LSWCuttingPlane.SFMArcs.ymax y = ORCore.maxVal y :=
  rfl
