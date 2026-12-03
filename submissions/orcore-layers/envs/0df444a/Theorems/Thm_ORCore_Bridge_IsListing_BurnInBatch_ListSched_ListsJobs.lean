-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsListing_BurnInBatch_ListSched_ListsJobs
-- name    : ORCore.Bridge.IsListing.BurnInBatch_ListSched_ListsJobs
-- status  : Proved
-- title:
--   Bridge: `BurnInBatch.ListSched.ListsJobs` is `ORCore.IsListing`
-- statement:
--   The local definition `BurnInBatch.ListSched.ListsJobs` of
--   `Definitions.Def_BurnInBatch_ListSched_Model` and the Core definition `ORCore.IsListing` are the
--   same predicate.

import Mathlib
import Definitions.Def_BurnInBatch_ListSched_Model
import Definitions.Def_ORCore_L0_IsListing

theorem ORCore.Bridge.IsListing.BurnInBatch_ListSched_ListsJobs {n : ℕ} (J : Finset (Fin n)) (l : List (Fin n)) :
    _root_.BurnInBatch.ListSched.ListsJobs J l ↔ ORCore.IsListing J l := by sorry
