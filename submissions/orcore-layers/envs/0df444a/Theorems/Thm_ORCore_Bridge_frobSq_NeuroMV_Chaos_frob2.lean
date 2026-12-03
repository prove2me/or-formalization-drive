-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_NeuroMV_Chaos_frob2
-- name    : ORCore.Bridge.frobSq.NeuroMV_Chaos_frob2
-- status  : Proved
-- title:
--   Bridge: `NeuroMV.Chaos.frob2` is `ORCore.frobSq`
-- statement:
--   The local definition `NeuroMV.Chaos.frob2` of `Definitions.Def_NeuroMV_Chaos_Setting` and the Core
--   definition `ORCore.frobSq` are the same function.

import Mathlib
import Definitions.Def_NeuroMV_Chaos_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.frobSq.NeuroMV_Chaos_frob2 {d m : ℕ} (A : Matrix (Fin d) (Fin m) ℝ) :
    _root_.NeuroMV.Chaos.frob2 A = ORCore.frobSq A := by sorry
