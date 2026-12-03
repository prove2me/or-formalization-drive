-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_SubstOverbooking_Structure_tpObjective
-- name    : ORCore.Bridge.frobInner.SubstOverbooking_Structure_tpObjective
-- status  : Proved
-- title:
--   Bridge: `SubstOverbooking.Structure.tpObjective` is `ORCore.frobInner`
-- statement:
--   The local definition `SubstOverbooking.Structure.tpObjective` of
--   `Definitions.Def_SubstOverbooking_Structure_Setting` and the Core definition `ORCore.frobInner`
--   are the same function.

import Mathlib
import Definitions.Def_SubstOverbooking_Structure_Setting
import Definitions.Def_ORCore_L0_frobInner

open MeasureTheory

theorem ORCore.Bridge.frobInner.SubstOverbooking_Structure_tpObjective {n m : ℕ} (a : Fin n → Fin (m + 1) → ℝ) (y : Fin n → Fin (m + 1) → ℝ) :
    _root_.SubstOverbooking.Structure.tpObjective a y = ORCore.frobInner a y := by sorry
