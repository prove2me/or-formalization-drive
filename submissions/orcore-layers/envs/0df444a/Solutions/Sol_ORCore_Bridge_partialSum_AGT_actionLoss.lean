-- Prove2me | solution 1 for ORCore.Bridge.partialSum.AGT_actionLoss

import Mathlib
import Definitions.Def_agt_regret
import Definitions.Def_ORCore_L0_partialSum

open Finset

theorem solution {n : ℕ} (ℓ : ℕ → Fin n → ℝ) (k : Fin n) (T : ℕ) :
    _root_.AGT.actionLoss ℓ k T = ORCore.partialSum ℓ T k :=
  rfl
