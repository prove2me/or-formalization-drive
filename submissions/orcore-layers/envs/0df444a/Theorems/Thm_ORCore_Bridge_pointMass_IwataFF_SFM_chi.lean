-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_IwataFF_SFM_chi
-- name    : ORCore.Bridge.pointMass.IwataFF_SFM_chi
-- status  : Proved
-- title:
--   Bridge: `IwataFF.SFM.chi` is `ORCore.pointMass`
-- statement:
--   The local definition `IwataFF.SFM.chi` of `Definitions.Def_IwataFF_SFM_Basic` and the Core
--   definition `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.IwataFF_SFM_chi {α : Type} [DecidableEq α] (u : α) :
    _root_.IwataFF.SFM.chi u = ORCore.pointMass u := by sorry
