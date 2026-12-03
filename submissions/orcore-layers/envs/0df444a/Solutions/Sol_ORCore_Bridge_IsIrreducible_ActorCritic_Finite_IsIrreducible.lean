-- Prove2me | solution 1 for ORCore.Bridge.IsIrreducible.ActorCritic_Finite_IsIrreducible

import Mathlib
import Definitions.Def_ActorCritic_Finite_MDP
import Definitions.Def_ORCore_L0_IsIrreducible

theorem solution {S : Type} [Fintype S] [DecidableEq S] (A : Matrix S S ℝ) :
    _root_.ActorCritic.Finite.IsIrreducible A ↔ ORCore.IsIrreducible A :=
  Iff.rfl
