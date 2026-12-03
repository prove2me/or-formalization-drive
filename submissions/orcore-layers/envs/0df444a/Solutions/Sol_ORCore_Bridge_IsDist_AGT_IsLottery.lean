-- Prove2me | solution 1 for ORCore.Bridge.IsDist.AGT_IsLottery

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {α : Type*} [Fintype α] (p : α → ℝ) :
    _root_.AGT.IsLottery p ↔ ORCore.IsDist p :=
  Iff.rfl
