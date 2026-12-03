-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.FatkhullinPolyak_Discrete_frobNorm

import Mathlib
import Definitions.Def_FatkhullinPolyak_Discrete_Matrix
import Definitions.Def_ORCore_L0_frobNorm

theorem solution {p q : ℕ} (M : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Discrete.frobNorm M = ORCore.frobNorm M :=
  rfl
