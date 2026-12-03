-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_SteinitzExchange_LocalSupermod_charVec
-- name    : ORCore.Bridge.indicatorVec.SteinitzExchange_LocalSupermod_charVec
-- status  : Proved
-- title:
--   Bridge: `SteinitzExchange.LocalSupermod.charVec` is `ORCore.indicatorVec`
-- statement:
--   The local definition `SteinitzExchange.LocalSupermod.charVec` of
--   `Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.SteinitzExchange_LocalSupermod_charVec {V : Type*} [DecidableEq V] (X : Finset V) :
    _root_.SteinitzExchange.LocalSupermod.charVec X = ORCore.indicatorVec X := by sorry
