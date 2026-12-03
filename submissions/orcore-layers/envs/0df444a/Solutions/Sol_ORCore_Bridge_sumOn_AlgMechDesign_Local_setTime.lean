-- Prove2me | solution 1 for ORCore.Bridge.sumOn.AlgMechDesign_Local_setTime

import Mathlib
import Definitions.Def_AlgMechDesign_Local_Prices
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem solution {k : ℕ} (ti : Fin k → ℝ) (X : Finset (Fin k)) :
    _root_.AlgMechDesign.Local.setTime ti X = ORCore.sumOn ti X :=
  rfl
