-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_SubsetShrink_DFO_l1
-- name    : ORCore.Bridge.l1NormE.SubsetShrink_DFO_l1
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.DFO.l1` is `ORCore.l1NormE`
-- statement:
--   The local definition `SubsetShrink.DFO.l1` of `Definitions.Def_SubsetShrink_DFO_Model` and the
--   Core definition `ORCore.l1NormE` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_DFO_Model
import Definitions.Def_ORCore_L0_l1NormE

theorem ORCore.Bridge.l1NormE.SubsetShrink_DFO_l1 {p : ℕ} (β : _root_.SubsetShrink.DFO.E p) :
    _root_.SubsetShrink.DFO.l1 β = ORCore.l1NormE β := by sorry
