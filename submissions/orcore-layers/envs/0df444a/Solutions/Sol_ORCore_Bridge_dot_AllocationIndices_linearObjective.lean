-- Prove2me | solution 1 for ORCore.Bridge.dot.AllocationIndices_linearObjective

import Mathlib
import Definitions.Def_AllocationIndices_Achievable
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Finset

theorem solution {N : ℕ} (r x : Fin N → ℝ) :
    _root_.AllocationIndices.linearObjective r x = ORCore.dot r x :=
  rfl
