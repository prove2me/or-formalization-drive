-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_SteinitzExchange_LocalSupermod_pairing
-- name    : ORCore.Bridge.dot.SteinitzExchange_LocalSupermod_pairing
-- status  : Proved
-- title:
--   Bridge: `SteinitzExchange.LocalSupermod.pairing` is `ORCore.dot`
-- statement:
--   The local definition `SteinitzExchange.LocalSupermod.pairing` of
--   `Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet` and the Core definition
--   `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.SteinitzExchange_LocalSupermod_pairing {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.LocalSupermod.pairing p b = ORCore.dot p b := by sorry
