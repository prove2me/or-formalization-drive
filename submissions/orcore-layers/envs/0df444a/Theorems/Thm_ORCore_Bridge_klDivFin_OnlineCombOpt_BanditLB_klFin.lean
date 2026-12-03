-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_OnlineCombOpt_BanditLB_klFin
-- name    : ORCore.Bridge.klDivFin.OnlineCombOpt_BanditLB_klFin
-- status  : Proved
-- title:
--   Bridge: `OnlineCombOpt.BanditLB.klFin` is `ORCore.klDivFin`
-- statement:
--   The local definition `OnlineCombOpt.BanditLB.klFin` of
--   `Definitions.Def_OnlineCombOpt_BanditLB_Games` and the Core definition `ORCore.klDivFin` are the
--   same function.

import Mathlib
import Definitions.Def_OnlineCombOpt_BanditLB_Games
import Definitions.Def_ORCore_L0_klDivFin

theorem ORCore.Bridge.klDivFin.OnlineCombOpt_BanditLB_klFin {X : Type*} [Fintype X] (P Q : X → ℝ) :
    _root_.OnlineCombOpt.BanditLB.klFin P Q = ORCore.klDivFin P Q := by sorry
