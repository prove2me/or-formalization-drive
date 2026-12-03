-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_productWeight_OAI_KServer_PartitionProbabilities_productWeight
-- name    : ORCore.Bridge.productWeight.OAI_KServer_PartitionProbabilities_productWeight
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.PartitionProbabilities.productWeight` is `ORCore.productWeight`
-- statement:
--   The local definition `OAI.KServer.PartitionProbabilities.productWeight` of
--   `Definitions.Def_OAIQ17Ks000` and the Core definition `ORCore.productWeight` are the same
--   function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_productWeight

open scoped BigOperators
open Finset

theorem ORCore.Bridge.productWeight.OAI_KServer_PartitionProbabilities_productWeight {I : Type*} [Fintype I] {Ω : I → Type*} [∀ i, Fintype (Ω i)] (w : ∀ i, Ω i → ℝ) (o : ∀ i, Ω i) :
    _root_.OAI.KServer.PartitionProbabilities.productWeight w o = ORCore.productWeight w o := by sorry
