-- Prove2me | solution 1 for ORCore.Bridge.frobInner.FatkhullinPolyak_Discrete_frobInner

import Mathlib
import Definitions.Def_FatkhullinPolyak_Discrete_Matrix
import Definitions.Def_ORCore_L0_frobInner

theorem solution {p q : ℕ} (M N : Matrix (Fin p) (Fin q) ℝ) :
    _root_.FatkhullinPolyak.Discrete.frobInner M N = ORCore.frobInner M N :=
  rfl
