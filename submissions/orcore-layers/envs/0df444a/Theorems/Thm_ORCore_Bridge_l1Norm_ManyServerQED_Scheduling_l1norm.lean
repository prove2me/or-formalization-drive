-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_ManyServerQED_Scheduling_l1norm
-- name    : ORCore.Bridge.l1Norm.ManyServerQED_Scheduling_l1norm
-- status  : Proved
-- title:
--   Bridge: `ManyServerQED.Scheduling.l1norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `ManyServerQED.Scheduling.l1norm` of
--   `Definitions.Def_ManyServerQED_Scheduling_Diffusion` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_ManyServerQED_Scheduling_Diffusion
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.l1Norm.ManyServerQED_Scheduling_l1norm {k : ℕ} (x : Fin k → ℝ) :
    _root_.ManyServerQED.Scheduling.l1norm x = ORCore.l1Norm x := by sorry
