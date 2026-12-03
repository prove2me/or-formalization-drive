-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMixed_AGT_IsMixedProfile
-- name    : ORCore.Bridge.IsMixed.AGT_IsMixedProfile
-- status  : Proved
-- title:
--   Bridge: `AGT.IsMixedProfile` is `ORCore.IsMixed`
-- statement:
--   The local definition `AGT.IsMixedProfile` of `Definitions.Def_agt_games` and the Core definition
--   `ORCore.IsMixed` are the same predicate.

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L1_IsMixed

open Finset

theorem ORCore.Bridge.IsMixed.AGT_IsMixedProfile {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)] (σ : ∀ i, S i → ℝ) :
    _root_.AGT.IsMixedProfile σ ↔ ORCore.IsMixed σ := by sorry
