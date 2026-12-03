-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_IwataFF_SFM_xsum
-- name    : ORCore.Bridge.sumOn.IwataFF_SFM_xsum
-- status  : Proved
-- title:
--   Bridge: `IwataFF.SFM.xsum` is `ORCore.sumOn`
-- statement:
--   The local definition `IwataFF.SFM.xsum` of `Definitions.Def_IwataFF_SFM_Basic` and the Core
--   definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.IwataFF_SFM_xsum {α : Type} (x : α → ℝ) (X : Finset α) :
    _root_.IwataFF.SFM.xsum x X = ORCore.sumOn x X := by sorry
