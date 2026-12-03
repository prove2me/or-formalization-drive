-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.RobustMDP_EntropyInner_klDiv

import Mathlib
import Definitions.Def_RobustMDP_EntropyInner_klBall
import Definitions.Def_ORCore_L0_klDivFin

theorem solution {n : ℕ} (p q : Fin n → ℝ) :
    _root_.RobustMDP.EntropyInner.klDiv p q = ORCore.klDivFin p q :=
  rfl
