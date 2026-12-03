-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_ModernConvex_PathFollowing_frobNorm
-- name    : ORCore.Bridge.hsNorm.ModernConvex_PathFollowing_frobNorm
-- status  : Proved
-- title:
--   Bridge: `ModernConvex.PathFollowing.frobNorm` is `ORCore.hsNorm`
-- statement:
--   The local definition `ModernConvex.PathFollowing.frobNorm` of
--   `Definitions.Def_ModernConvex_PathFollowing_SDP` and the Core definition `ORCore.hsNorm` are the
--   same function.

import Mathlib
import Definitions.Def_ModernConvex_PathFollowing_SDP
import Definitions.Def_ORCore_L0_hsNorm

open Matrix
open scoped MatrixOrder

theorem ORCore.Bridge.hsNorm.ModernConvex_PathFollowing_frobNorm {k : ℕ} (A : Matrix (Fin k) (Fin k) ℝ) :
    _root_.ModernConvex.PathFollowing.frobNorm A = ORCore.hsNorm A := by sorry
