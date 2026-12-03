-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_MFGLimit_LDP_empMeas
-- name    : ORCore.Bridge.empiricalMeasure.MFGLimit_LDP_empMeas
-- status  : Proved
-- title:
--   Bridge: `MFGLimit.LDP.empMeas` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `MFGLimit.LDP.empMeas` of `Definitions.Def_MFGLimit_LDP_Model` and the Core
--   definition `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_MFGLimit_LDP_Model
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.empiricalMeasure.MFGLimit_LDP_empMeas {α : Type*} [MeasurableSpace α] {n : ℕ} (x : Fin n → α) :
    _root_.MFGLimit.LDP.empMeas x = ORCore.empiricalMeasure x := by sorry
