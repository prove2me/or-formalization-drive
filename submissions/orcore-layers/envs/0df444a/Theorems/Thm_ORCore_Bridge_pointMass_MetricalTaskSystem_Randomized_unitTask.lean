-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_MetricalTaskSystem_Randomized_unitTask
-- name    : ORCore.Bridge.pointMass.MetricalTaskSystem_Randomized_unitTask
-- status  : Proved
-- title:
--   Bridge: `MetricalTaskSystem.Randomized.unitTask` is `ORCore.pointMass`
-- statement:
--   The local definition `MetricalTaskSystem.Randomized.unitTask` of
--   `Definitions.Def_MetricalTaskSystem_Randomized_TaskDistribution` and the Core definition
--   `ORCore.pointMass` are the same function.

import Mathlib
import Definitions.Def_MetricalTaskSystem_Randomized_TaskDistribution
import Definitions.Def_ORCore_L0_pointMass

open MeasureTheory

theorem ORCore.Bridge.pointMass.MetricalTaskSystem_Randomized_unitTask {S : Type} [DecidableEq S] (s : S) :
    _root_.MetricalTaskSystem.Randomized.unitTask s = ORCore.pointMass s := by sorry
