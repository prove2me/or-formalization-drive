-- Prove2me | solution 1 for ORCore.Bridge.total.PoWMining_Investment_activeCumCost

import Mathlib
import Definitions.Def_PoWMining_Investment_ClosedForm
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (c : Fin n → ℝ) :
    _root_.PoWMining.Investment.activeCumCost c = ORCore.total c :=
  rfl
