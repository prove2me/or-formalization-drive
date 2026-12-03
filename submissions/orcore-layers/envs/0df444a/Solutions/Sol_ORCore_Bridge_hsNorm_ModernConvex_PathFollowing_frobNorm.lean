-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.ModernConvex_PathFollowing_frobNorm

import Mathlib
import Definitions.Def_ModernConvex_PathFollowing_SDP
import Definitions.Def_ORCore_L0_hsNorm

open Matrix
open scoped MatrixOrder

theorem solution {k : ℕ} (A : Matrix (Fin k) (Fin k) ℝ) :
    _root_.ModernConvex.PathFollowing.frobNorm A = ORCore.hsNorm A :=
  rfl
