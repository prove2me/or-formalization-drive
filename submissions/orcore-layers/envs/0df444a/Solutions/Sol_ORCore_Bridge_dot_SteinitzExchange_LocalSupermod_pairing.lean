-- Prove2me | solution 1 for ORCore.Bridge.dot.SteinitzExchange_LocalSupermod_pairing

import Mathlib
import Definitions.Def_SteinitzExchange_LocalSupermod_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem solution {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.LocalSupermod.pairing p b = ORCore.dot p b :=
  rfl
