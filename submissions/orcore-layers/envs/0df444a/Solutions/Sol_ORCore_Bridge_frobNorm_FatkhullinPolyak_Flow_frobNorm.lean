-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.FatkhullinPolyak_Flow_frobNorm

import Mathlib
import Definitions.Def_FatkhullinPolyak_Flow_LQR
import Definitions.Def_ORCore_L0_frobNorm

open Matrix

theorem solution {p q : ℕ} (M : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Flow.frobNorm M = ORCore.frobNorm M :=
  rfl
