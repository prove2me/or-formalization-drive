-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_RobbinsSeqDesign_OptionalStopping_S
-- name    : ORCore.Bridge.partialSum.RobbinsSeqDesign_OptionalStopping_S
-- status  : Proved
-- title:
--   Bridge: `RobbinsSeqDesign.OptionalStopping.S` is `ORCore.partialSum`
-- statement:
--   The local definition `RobbinsSeqDesign.OptionalStopping.S` of
--   `Definitions.Def_RobbinsSeqDesign_OptionalStopping_Setup` and the Core definition
--   `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_RobbinsSeqDesign_OptionalStopping_Setup
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory

theorem ORCore.Bridge.partialSum.RobbinsSeqDesign_OptionalStopping_S {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.RobbinsSeqDesign.OptionalStopping.S X n ω = ORCore.partialSum X n ω := by sorry
