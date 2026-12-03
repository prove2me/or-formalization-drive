-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.SteinitzExchange_LocalSupermod_charVec

import Mathlib
import Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type*} [DecidableEq V] (X : Finset V) :
    _root_.SteinitzExchange.LocalSupermod.charVec X = ORCore.indicatorVec X :=
  rfl
