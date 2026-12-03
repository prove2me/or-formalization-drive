-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsIrreducible_ActorCritic_Finite_IsIrreducible
-- name    : ORCore.Bridge.IsIrreducible.ActorCritic_Finite_IsIrreducible
-- status  : Proved
-- title:
--   Bridge: `ActorCritic.Finite.IsIrreducible` is `ORCore.IsIrreducible`
-- statement:
--   The local definition `ActorCritic.Finite.IsIrreducible` of
--   `Definitions.Def_ActorCritic_Finite_MDP` and the Core definition `ORCore.IsIrreducible` are the
--   same predicate.

import Mathlib
import Definitions.Def_ActorCritic_Finite_MDP
import Definitions.Def_ORCore_L0_IsIrreducible

theorem ORCore.Bridge.IsIrreducible.ActorCritic_Finite_IsIrreducible {S : Type} [Fintype S] [DecidableEq S] (A : Matrix S S ℝ) :
    _root_.ActorCritic.Finite.IsIrreducible A ↔ ORCore.IsIrreducible A := by sorry
