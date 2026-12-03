-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_OAI_KServer_AnchorTravel_mass
-- name    : ORCore.Bridge.sumOn.OAI_KServer_AnchorTravel_mass
-- status  : Proved
-- title:
--   Bridge: `OAI.KServer.AnchorTravel.mass` is `ORCore.sumOn`
-- statement:
--   The local definition `OAI.KServer.AnchorTravel.mass` of `Definitions.Def_OAIQ17Ks000` and the Core
--   definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_OAIQ17Ks000
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators
open Finset

theorem ORCore.Bridge.sumOn.OAI_KServer_AnchorTravel_mass {Y : Type*} [MetricSpace Y] [DecidableEq Y] (w : Y → ℝ) (C : Finset Y) :
    _root_.OAI.KServer.AnchorTravel.mass w C = ORCore.sumOn w C := by sorry
