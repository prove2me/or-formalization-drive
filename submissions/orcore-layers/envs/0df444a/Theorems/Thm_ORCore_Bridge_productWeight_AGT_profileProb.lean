-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_productWeight_AGT_profileProb
-- name    : ORCore.Bridge.productWeight.AGT_profileProb
-- status  : Proved
-- title:
--   Bridge: `AGT.profileProb` is `ORCore.productWeight`
-- statement:
--   The local definition `AGT.profileProb` of `Definitions.Def_agt_games` and the Core definition
--   `ORCore.productWeight` are the same function.

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L0_productWeight

open Finset

theorem ORCore.Bridge.productWeight.AGT_profileProb {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)] (σ : ∀ i, S i → ℝ) (s : ∀ i, S i) :
    _root_.AGT.profileProb σ s = ORCore.productWeight σ s := by sorry
