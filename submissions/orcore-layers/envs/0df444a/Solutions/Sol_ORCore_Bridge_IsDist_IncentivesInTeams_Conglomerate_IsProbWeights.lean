-- Prove2me | solution 1 for ORCore.Bridge.IsDist.IncentivesInTeams_Conglomerate_IsProbWeights

import Mathlib
import Definitions.Def_IncentivesInTeams_Conglomerate_Model
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {α : Type*} [Fintype α] (w : α → ℝ) :
    _root_.IncentivesInTeams.Conglomerate.IsProbWeights w ↔ ORCore.IsDist w :=
  Iff.rfl
