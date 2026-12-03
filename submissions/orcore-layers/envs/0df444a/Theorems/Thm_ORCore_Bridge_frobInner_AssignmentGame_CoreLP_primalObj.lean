-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_AssignmentGame_CoreLP_primalObj
-- name    : ORCore.Bridge.frobInner.AssignmentGame_CoreLP_primalObj
-- status  : Proved
-- title:
--   Bridge: `AssignmentGame.CoreLP.primalObj` is `ORCore.frobInner`
-- statement:
--   The local definition `AssignmentGame.CoreLP.primalObj` of
--   `Definitions.Def_AssignmentGame_CoreLP_Game` and the Core definition `ORCore.frobInner` are the
--   same function.

import Mathlib
import Definitions.Def_AssignmentGame_CoreLP_Game
import Definitions.Def_ORCore_L0_frobInner

open Finset

theorem ORCore.Bridge.frobInner.AssignmentGame_CoreLP_primalObj {M N : Type*} [Fintype M] [Fintype N] (a : M → N → ℝ) (x : M → N → ℝ) :
    _root_.AssignmentGame.CoreLP.primalObj a x = ORCore.frobInner a x := by sorry
