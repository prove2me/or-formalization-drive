-- Prove2me | solution 1 for ORCore.Bridge.frobSq.InventoryAnomaly_EW_frobSq

import Mathlib
import Definitions.Def_InventoryAnomaly_EW_Model
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory
open scoped NNReal

theorem solution {a b : ℕ} (A : Matrix (Fin a) (Fin b) ℝ) :
    _root_.InventoryAnomaly.EW.frobSq A = ORCore.frobSq A :=
  rfl
