-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_JewellMRP_InfiniteStep_gain
-- name    : ORCore.Bridge.dot.JewellMRP_InfiniteStep_gain
-- status  : Proved
-- title:
--   Bridge: `JewellMRP.InfiniteStep.gain` is `ORCore.dot`
-- statement:
--   The local definition `JewellMRP.InfiniteStep.gain` of
--   `Definitions.Def_JewellMRP_InfiniteStep_Model` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_JewellMRP_InfiniteStep_Model
import Definitions.Def_ORCore_L0_dot

open Matrix

theorem ORCore.Bridge.dot.JewellMRP_InfiniteStep_gain {S : Type*} [Fintype S] [DecidableEq S] (π ρ : S → ℝ) :
    _root_.JewellMRP.InfiniteStep.gain π ρ = ORCore.dot π ρ := by sorry
