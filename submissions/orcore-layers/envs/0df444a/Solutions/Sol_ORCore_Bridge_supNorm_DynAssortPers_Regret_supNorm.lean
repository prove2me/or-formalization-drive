-- Prove2me | solution 1 for ORCore.Bridge.supNorm.DynAssortPers_Regret_supNorm

import Mathlib
import Definitions.Def_DynAssortPers_Regret_MNL
import Definitions.Def_ORCore_L0_supNorm

theorem solution {n : ℕ} (w : Fin n → ℝ) :
    _root_.DynAssortPers.Regret.supNorm w = ORCore.supNorm w :=
  rfl
