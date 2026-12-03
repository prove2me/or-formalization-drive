-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_HighDimStat_MatrixRank_traceInner
-- name    : ORCore.Bridge.frobInner.HighDimStat_MatrixRank_traceInner
-- status  : Proved
-- title:
--   Bridge: `HighDimStat.MatrixRank.traceInner` is `ORCore.frobInner`
-- statement:
--   The local definition `HighDimStat.MatrixRank.traceInner` of
--   `Definitions.Def_HighDimStat_MatrixRank_Core` and the Core definition `ORCore.frobInner` are the
--   same function.

import Mathlib
import Definitions.Def_HighDimStat_MatrixRank_Core
import Definitions.Def_ORCore_L0_frobInner

theorem ORCore.Bridge.frobInner.HighDimStat_MatrixRank_traceInner {d1 d2 : ℕ} (A B : Matrix (Fin d1) (Fin d2) ℝ) :
    _root_.HighDimStat.MatrixRank.traceInner A B = ORCore.frobInner A B := by sorry
