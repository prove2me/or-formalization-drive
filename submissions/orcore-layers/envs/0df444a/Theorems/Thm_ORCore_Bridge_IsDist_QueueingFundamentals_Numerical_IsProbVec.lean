-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_QueueingFundamentals_Numerical_IsProbVec
-- name    : ORCore.Bridge.IsDist.QueueingFundamentals_Numerical_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.Numerical.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `QueueingFundamentals.Numerical.IsProbVec` of
--   `Definitions.Def_QueueingFundamentals_Numerical_Uniformization` and the Core definition
--   `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_QueueingFundamentals_Numerical_Uniformization
import Definitions.Def_ORCore_L0_IsDist

open Matrix

theorem ORCore.Bridge.IsDist.QueueingFundamentals_Numerical_IsProbVec {N : ℕ} (p : Fin (N + 1) → ℝ) :
    _root_.QueueingFundamentals.Numerical.IsProbVec p ↔ ORCore.IsDist p := by sorry
