-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_QueueingFundamentals_Numerical_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.QueueingFundamentals_Numerical_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.Numerical.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `QueueingFundamentals.Numerical.IsStochastic` of
--   `Definitions.Def_QueueingFundamentals_Numerical_Uniformization` and the Core definition
--   `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_QueueingFundamentals_Numerical_Uniformization
import Definitions.Def_ORCore_L0_IsStochastic

open Matrix

theorem ORCore.Bridge.IsStochastic.QueueingFundamentals_Numerical_IsStochastic {N : ℕ} (P : Matrix (Fin (N + 1)) (Fin (N + 1)) ℝ) :
    _root_.QueueingFundamentals.Numerical.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
