-- Prove2me | solution 1 for ORCore.Bridge.IsDist.CorruptRobustRL_Supervised_IsProbVec

import Mathlib
import Definitions.Def_CorruptRobustRL_Supervised_MDP
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CorruptRobustRL.Supervised.IsProbVec p ↔ ORCore.IsDist p :=
  Iff.rfl
