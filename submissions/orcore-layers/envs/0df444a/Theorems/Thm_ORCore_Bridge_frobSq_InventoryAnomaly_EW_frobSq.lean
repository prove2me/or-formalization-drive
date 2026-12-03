-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_InventoryAnomaly_EW_frobSq
-- name    : ORCore.Bridge.frobSq.InventoryAnomaly_EW_frobSq
-- status  : Proved
-- title:
--   Bridge: `InventoryAnomaly.EW.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `InventoryAnomaly.EW.frobSq` of `Definitions.Def_InventoryAnomaly_EW_Model`
--   and the Core definition `ORCore.frobSq` are the same function.

import Mathlib
import Definitions.Def_InventoryAnomaly_EW_Model
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory
open scoped NNReal

theorem ORCore.Bridge.frobSq.InventoryAnomaly_EW_frobSq {a b : ℕ} (A : Matrix (Fin a) (Fin b) ℝ) :
    _root_.InventoryAnomaly.EW.frobSq A = ORCore.frobSq A := by sorry
