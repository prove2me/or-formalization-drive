-- Prove2me | solution 1 for ORCore.Bridge.dot.SteinitzExchange_Extension_pairing

import Mathlib
import Definitions.Def_SteinitzExchange_Extension_IntegralBaseSet
import Definitions.Def_ORCore_L0_dot

theorem solution {V : Type*} [Fintype V] (p b : V → ℝ) :
    _root_.SteinitzExchange.Extension.pairing p b = ORCore.dot p b :=
  rfl
