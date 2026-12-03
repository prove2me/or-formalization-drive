-- Prove2me | solution 1 for ORCore.Bridge.IsDist.FragLOB_Collapse_IsSimplexPoint

import Mathlib
import Definitions.Def_FragLOB_Collapse_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem solution {N : ℕ} (p : Fin (N + 1) → ℝ) :
    _root_.FragLOB.Collapse.IsSimplexPoint p ↔ ORCore.IsDist p :=
  Iff.rfl
