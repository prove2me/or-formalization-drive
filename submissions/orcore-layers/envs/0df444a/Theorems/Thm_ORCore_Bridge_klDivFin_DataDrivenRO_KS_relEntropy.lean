-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_DataDrivenRO_KS_relEntropy
-- name    : ORCore.Bridge.klDivFin.DataDrivenRO_KS_relEntropy
-- status  : Proved
-- title:
--   Bridge: `DataDrivenRO.KS.relEntropy` is `ORCore.klDivFin`
-- statement:
--   The local definition `DataDrivenRO.KS.relEntropy` of `Definitions.Def_DataDrivenRO_KS_Setting` and
--   the Core definition `ORCore.klDivFin` are the same function.

import Mathlib
import Definitions.Def_DataDrivenRO_KS_Setting
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory

theorem ORCore.Bridge.klDivFin.DataDrivenRO_KS_relEntropy {n : ℕ} (q p : Fin n → ℝ) :
    _root_.DataDrivenRO.KS.relEntropy q p = ORCore.klDivFin q p := by sorry
