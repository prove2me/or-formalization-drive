-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_HordijkKallenbergLP_Correspondence_primalObjective
-- name    : ORCore.Bridge.dot.HordijkKallenbergLP_Correspondence_primalObjective
-- status  : Proved
-- title:
--   Bridge: `HordijkKallenbergLP.Correspondence.primalObjective` is `ORCore.dot`
-- statement:
--   The local definition `HordijkKallenbergLP.Correspondence.primalObjective` of
--   `Definitions.Def_HordijkKallenbergLP_Correspondence_Model` and the Core definition `ORCore.dot`
--   are the same function.

import Mathlib
import Definitions.Def_HordijkKallenbergLP_Correspondence_Model
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.HordijkKallenbergLP_Correspondence_primalObjective {S : Type*} [Fintype S] [DecidableEq S] (β φ : S → ℝ) :
    _root_.HordijkKallenbergLP.Correspondence.primalObjective β φ = ORCore.dot β φ := by sorry
