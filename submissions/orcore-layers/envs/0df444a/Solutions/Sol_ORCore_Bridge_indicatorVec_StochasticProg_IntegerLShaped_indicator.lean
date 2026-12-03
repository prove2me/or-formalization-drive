-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.StochasticProg_IntegerLShaped_indicator

import Mathlib
import Definitions.Def_StochasticProg_IntegerLShaped_Instance
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {n1 : ℕ} (S : Finset (Fin n1)) :
    _root_.StochasticProg.IntegerLShaped.indicator S = ORCore.indicatorVec S :=
  rfl
