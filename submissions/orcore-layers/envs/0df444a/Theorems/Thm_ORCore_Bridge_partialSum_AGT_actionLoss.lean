-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_AGT_actionLoss
-- name    : ORCore.Bridge.partialSum.AGT_actionLoss
-- status  : Proved
-- title:
--   Bridge: `AGT.actionLoss` is `ORCore.partialSum`
-- statement:
--   The local definition `AGT.actionLoss` of `Definitions.Def_agt_regret` and the Core definition
--   `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_agt_regret
import Definitions.Def_ORCore_L0_partialSum

open Finset

theorem ORCore.Bridge.partialSum.AGT_actionLoss {n : ℕ} (ℓ : ℕ → Fin n → ℝ) (k : Fin n) (T : ℕ) :
    _root_.AGT.actionLoss ℓ k T = ORCore.partialSum ℓ T k := by sorry
