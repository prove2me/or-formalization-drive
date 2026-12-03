-- Prove2me | solution 1 for ORCore.Bridge.dot.SteinitzExchange_Duality_pairing

import Mathlib
import Definitions.Def_SteinitzExchange_Duality_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem solution {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.Duality.pairing p b = ORCore.dot p b :=
  rfl
