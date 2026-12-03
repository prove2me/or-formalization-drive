-- Prove2me | solution 1 for ORCore.Bridge.frobSq.NeuroMV_WellPosed_frobSq

import Mathlib
import Definitions.Def_NeuroMV_WellPosed_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution {a b : ℕ} (A : Matrix (Fin a) (Fin b) ℝ) :
    _root_.NeuroMV.WellPosed.frobSq A = ORCore.frobSq A :=
  rfl
