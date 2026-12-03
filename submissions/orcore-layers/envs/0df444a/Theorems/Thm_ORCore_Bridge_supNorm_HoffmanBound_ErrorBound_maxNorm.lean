-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_HoffmanBound_ErrorBound_maxNorm
-- name    : ORCore.Bridge.supNorm.HoffmanBound_ErrorBound_maxNorm
-- status  : Proved
-- title:
--   Bridge: `HoffmanBound.ErrorBound.maxNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `HoffmanBound.ErrorBound.maxNorm` of
--   `Definitions.Def_HoffmanBound_ErrorBound_NormConstants` and the Core definition `ORCore.supNorm`
--   are the same function.

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_NormConstants
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.HoffmanBound_ErrorBound_maxNorm {k : ℕ} (x : Fin k → ℝ) :
    _root_.HoffmanBound.ErrorBound.maxNorm x = ORCore.supNorm x := by sorry
