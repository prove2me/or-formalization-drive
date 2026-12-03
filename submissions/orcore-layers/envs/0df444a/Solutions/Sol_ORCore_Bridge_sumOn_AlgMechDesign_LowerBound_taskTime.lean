-- Prove2me | solution 1 for ORCore.Bridge.sumOn.AlgMechDesign_LowerBound_taskTime

import Mathlib
import Definitions.Def_AlgMechDesign_LowerBound_Model
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem solution {k : ℕ} (ti : Fin k → ℝ) (X : Finset (Fin k)) :
    _root_.AlgMechDesign.LowerBound.taskTime ti X = ORCore.sumOn ti X :=
  rfl
