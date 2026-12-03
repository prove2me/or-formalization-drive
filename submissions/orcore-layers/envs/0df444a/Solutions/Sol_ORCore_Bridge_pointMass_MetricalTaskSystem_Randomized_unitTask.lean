-- Prove2me | solution 1 for ORCore.Bridge.pointMass.MetricalTaskSystem_Randomized_unitTask

import Mathlib
import Definitions.Def_MetricalTaskSystem_Randomized_TaskDistribution
import Definitions.Def_ORCore_L0_pointMass

open MeasureTheory

theorem solution {S : Type} [DecidableEq S] (s : S) :
    _root_.MetricalTaskSystem.Randomized.unitTask s = ORCore.pointMass s :=
  rfl
