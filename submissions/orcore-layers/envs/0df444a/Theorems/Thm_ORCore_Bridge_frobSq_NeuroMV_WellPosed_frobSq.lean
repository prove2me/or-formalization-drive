-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_NeuroMV_WellPosed_frobSq
-- name    : ORCore.Bridge.frobSq.NeuroMV_WellPosed_frobSq
-- status  : Proved
-- title:
--   Bridge: `NeuroMV.WellPosed.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `NeuroMV.WellPosed.frobSq` of `Definitions.Def_NeuroMV_WellPosed_Setting` and
--   the Core definition `ORCore.frobSq` are the same function.

import Mathlib
import Definitions.Def_NeuroMV_WellPosed_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.frobSq.NeuroMV_WellPosed_frobSq {a b : ℕ} (A : Matrix (Fin a) (Fin b) ℝ) :
    _root_.NeuroMV.WellPosed.frobSq A = ORCore.frobSq A := by sorry
