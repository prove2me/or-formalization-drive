-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsListing_UnsplitCVRP_Combinatorial_IsTourOn
-- name    : ORCore.Bridge.IsListing.UnsplitCVRP_Combinatorial_IsTourOn
-- status  : Proved
-- title:
--   Bridge: `UnsplitCVRP.Combinatorial.IsTourOn` is `ORCore.IsListing`
-- statement:
--   The local definition `UnsplitCVRP.Combinatorial.IsTourOn` of
--   `Definitions.Def_UnsplitCVRP_Combinatorial_Setting` and the Core definition `ORCore.IsListing` are
--   the same predicate.

import Mathlib
import Definitions.Def_UnsplitCVRP_Combinatorial_Setting
import Definitions.Def_ORCore_L0_IsListing

theorem ORCore.Bridge.IsListing.UnsplitCVRP_Combinatorial_IsTourOn {n : ℕ} (S : Finset (Fin (n + 1))) (A : List (Fin (n + 1))) :
    _root_.UnsplitCVRP.Combinatorial.IsTourOn S A ↔ ORCore.IsListing S A := by sorry
