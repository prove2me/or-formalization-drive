-- Prove2me | solution 1 for ORCore.Bridge.frobInner.HighDimStat_MatrixRank_traceInner

import Mathlib
import Definitions.Def_HighDimStat_MatrixRank_Core
import Definitions.Def_ORCore_L0_frobInner

theorem solution {d1 d2 : ℕ} (A B : Matrix (Fin d1) (Fin d2) ℝ) :
    _root_.HighDimStat.MatrixRank.traceInner A B = ORCore.frobInner A B :=
  rfl
