-- Prove2me | solution 1 for ORCore.Bridge.productWeight.OAI_KServer_PartitionProbabilities_productWeight

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_productWeight

open scoped BigOperators
open Finset

theorem solution {I : Type*} [Fintype I] {Ω : I → Type*} [∀ i, Fintype (Ω i)] (w : ∀ i, Ω i → ℝ) (o : ∀ i, Ω i) :
    _root_.OAI.KServer.PartitionProbabilities.productWeight w o = ORCore.productWeight w o :=
  rfl
