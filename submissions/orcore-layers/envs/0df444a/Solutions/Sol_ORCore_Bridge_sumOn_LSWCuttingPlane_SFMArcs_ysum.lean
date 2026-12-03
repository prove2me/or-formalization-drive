-- Prove2me | solution 1 for ORCore.Bridge.sumOn.LSWCuttingPlane_SFMArcs_ysum

import Mathlib
import Definitions.Def_LSWCuttingPlane_SFMArcs_Setting
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem solution {n : ℕ} (y : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.LSWCuttingPlane.SFMArcs.ysum y S = ORCore.sumOn y S :=
  rfl
