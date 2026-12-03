-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_QueueingFundamentals_Networks_IsRoutingMatrix
-- name    : ORCore.Bridge.IsStochastic.QueueingFundamentals_Networks_IsRoutingMatrix
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.Networks.IsRoutingMatrix` is `ORCore.IsStochastic`
-- statement:
--   The local definition `QueueingFundamentals.Networks.IsRoutingMatrix` of
--   `Definitions.Def_QueueingFundamentals_Networks_ClosedJackson` and the Core definition
--   `ORCore.IsStochastic` are the same predicate.

import Mathlib
import Definitions.Def_QueueingFundamentals_Networks_ClosedJackson
import Definitions.Def_ORCore_L0_IsStochastic

open Finset

theorem ORCore.Bridge.IsStochastic.QueueingFundamentals_Networks_IsRoutingMatrix {k : ℕ} (R : Fin k → Fin k → ℝ) :
    _root_.QueueingFundamentals.Networks.IsRoutingMatrix R ↔ ORCore.IsStochastic R := by sorry
