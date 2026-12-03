-- Prove2me | solution 1 for ORCore.Bridge.frobSq.NeuroMV_Chaos_frob2

import Mathlib
import Definitions.Def_NeuroMV_Chaos_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {d m : ℕ} (A : Matrix (Fin d) (Fin m) ℝ) :
    _root_.NeuroMV.Chaos.frob2 A = ORCore.frobSq A :=
  rfl
