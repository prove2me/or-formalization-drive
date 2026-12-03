-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.RobustDP_ChiSquare_relEntropy

import Mathlib
import Definitions.Def_RobustDP_ChiSquare_RelEntropy
import Definitions.Def_ORCore_L0_klDivFin

theorem solution {S : Type*} [Fintype S] (p q : S → ℝ) :
    _root_.RobustDP.ChiSquare.relEntropy p q = ORCore.klDivFin p q :=
  rfl
