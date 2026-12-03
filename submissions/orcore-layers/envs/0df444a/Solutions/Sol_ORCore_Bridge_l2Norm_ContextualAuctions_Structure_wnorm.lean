-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ContextualAuctions_Structure_wnorm

import Mathlib
import Definitions.Def_ContextualAuctions_Structure_Structural
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem solution {d : ℕ} (w : Fin d → ℝ) :
    _root_.ContextualAuctions.Structure.wnorm w = ORCore.l2Norm w :=
  rfl
