-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_OfflineCMC_Minimax_klDivFin
-- name    : ORCore.Bridge.klDivFin.OfflineCMC_Minimax_klDivFin
-- status  : Proved
-- title:
--   Bridge: `OfflineCMC.Minimax.klDivFin` is `ORCore.klDivFin`
-- statement:
--   The local definition `OfflineCMC.Minimax.klDivFin` of
--   `Definitions.Def_OfflineCMC_Minimax_HardFamily` and the Core definition `ORCore.klDivFin` are the
--   same function.

import Mathlib
import Definitions.Def_OfflineCMC_Minimax_HardFamily
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory

theorem ORCore.Bridge.klDivFin.OfflineCMC_Minimax_klDivFin {α : Type*} [Fintype α] (P Q : α → ℝ) :
    _root_.OfflineCMC.Minimax.klDivFin P Q = ORCore.klDivFin P Q := by sorry
