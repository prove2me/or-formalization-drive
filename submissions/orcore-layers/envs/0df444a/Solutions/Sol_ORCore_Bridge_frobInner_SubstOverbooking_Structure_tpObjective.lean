-- Prove2me | solution 1 for ORCore.Bridge.frobInner.SubstOverbooking_Structure_tpObjective

import Mathlib
import Definitions.Def_SubstOverbooking_Structure_Setting
import Definitions.Def_ORCore_L0_frobInner

open MeasureTheory

theorem solution {n m : ℕ} (a : Fin n → Fin (m + 1) → ℝ) (y : Fin n → Fin (m + 1) → ℝ) :
    _root_.SubstOverbooking.Structure.tpObjective a y = ORCore.frobInner a y :=
  rfl
