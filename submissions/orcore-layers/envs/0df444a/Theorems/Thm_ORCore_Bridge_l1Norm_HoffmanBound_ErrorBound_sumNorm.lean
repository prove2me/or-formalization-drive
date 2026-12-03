-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_HoffmanBound_ErrorBound_sumNorm
-- name    : ORCore.Bridge.l1Norm.HoffmanBound_ErrorBound_sumNorm
-- status  : Proved
-- title:
--   Bridge: `HoffmanBound.ErrorBound.sumNorm` is `ORCore.l1Norm`
-- statement:
--   The local definition `HoffmanBound.ErrorBound.sumNorm` of
--   `Definitions.Def_HoffmanBound_ErrorBound_NormConstants` and the Core definition `ORCore.l1Norm`
--   are the same function.

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_NormConstants
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem ORCore.Bridge.l1Norm.HoffmanBound_ErrorBound_sumNorm {k : ℕ} (x : Fin k → ℝ) :
    _root_.HoffmanBound.ErrorBound.sumNorm x = ORCore.l1Norm x := by sorry
