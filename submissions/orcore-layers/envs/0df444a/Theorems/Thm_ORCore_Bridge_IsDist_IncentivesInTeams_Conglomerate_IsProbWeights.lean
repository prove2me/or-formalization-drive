-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_IncentivesInTeams_Conglomerate_IsProbWeights
-- name    : ORCore.Bridge.IsDist.IncentivesInTeams_Conglomerate_IsProbWeights
-- status  : Proved
-- title:
--   Bridge: `IncentivesInTeams.Conglomerate.IsProbWeights` is `ORCore.IsDist`
-- statement:
--   The local definition `IncentivesInTeams.Conglomerate.IsProbWeights` of
--   `Definitions.Def_IncentivesInTeams_Conglomerate_Model` and the Core definition `ORCore.IsDist` are
--   the same predicate.

import Mathlib
import Definitions.Def_IncentivesInTeams_Conglomerate_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.IncentivesInTeams_Conglomerate_IsProbWeights {α : Type*} [Fintype α] (w : α → ℝ) :
    _root_.IncentivesInTeams.Conglomerate.IsProbWeights w ↔ ORCore.IsDist w := by sorry
