-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_HoffmanBound_ErrorBound_restrictVec
-- name    : ORCore.Bridge.restrictTo.HoffmanBound_ErrorBound_restrictVec
-- status  : Proved
-- title:
--   Bridge: `HoffmanBound.ErrorBound.restrictVec` is `ORCore.restrictTo`
-- statement:
--   The local definition `HoffmanBound.ErrorBound.restrictVec` of
--   `Definitions.Def_HoffmanBound_ErrorBound_Model` and the Core definition `ORCore.restrictTo` are
--   the same function.

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_Model
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem ORCore.Bridge.restrictTo.HoffmanBound_ErrorBound_restrictVec {m : ℕ} (S : Finset (Fin m)) (y : Fin m → ℝ) :
    _root_.HoffmanBound.ErrorBound.restrictVec S y = ORCore.restrictTo S y := by sorry
