-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.QueueingFundamentals_Networks_IsRoutingMatrix

import Mathlib
import Definitions.Def_QueueingFundamentals_Networks_ClosedJackson
import Definitions.Def_ORCore_L0_IsStochastic

open Finset

theorem solution {k : ℕ} (R : Fin k → Fin k → ℝ) :
    _root_.QueueingFundamentals.Networks.IsRoutingMatrix R ↔ ORCore.IsStochastic R :=
  Iff.rfl
