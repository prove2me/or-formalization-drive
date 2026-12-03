-- Prove2me | solution 1 for ORCore.Bridge.frobInner.AssignmentGame_CoreLP_primalObj

import Mathlib
import Definitions.Def_AssignmentGame_CoreLP_Game
import Definitions.Def_ORCore_L0_frobInner

open Finset

theorem solution {M N : Type*} [Fintype M] [Fintype N] (a : M → N → ℝ) (x : M → N → ℝ) :
    _root_.AssignmentGame.CoreLP.primalObj a x = ORCore.frobInner a x :=
  rfl
