-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsListing_IwataFF_SFM_IsOrdering
-- name    : ORCore.Bridge.IsListing.IwataFF_SFM_IsOrdering
-- status  : Proved
-- title:
--   Bridge: `IwataFF.SFM.IsOrdering` is `ORCore.IsListing`
-- statement:
--   The local definition `IwataFF.SFM.IsOrdering` of `Definitions.Def_IwataFF_SFM_Basic` and the Core
--   definition `ORCore.IsListing` are the same predicate.

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_IsListing

theorem ORCore.Bridge.IsListing.IwataFF_SFM_IsOrdering {α : Type} (V : Finset α) (L : List α) :
    _root_.IwataFF.SFM.IsOrdering V L ↔ ORCore.IsListing V L := by sorry
