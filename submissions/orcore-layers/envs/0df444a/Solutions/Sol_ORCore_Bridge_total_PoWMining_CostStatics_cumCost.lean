-- Prove2me | solution 1 for ORCore.Bridge.total.PoWMining_CostStatics_cumCost

import Mathlib
import Definitions.Def_PoWMining_CostStatics_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (c : Fin n → ℝ) :
    _root_.PoWMining.CostStatics.cumCost c = ORCore.total c :=
  rfl
