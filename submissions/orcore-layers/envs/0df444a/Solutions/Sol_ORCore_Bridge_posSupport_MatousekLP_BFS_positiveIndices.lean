-- Prove2me | solution 1 for ORCore.Bridge.posSupport.MatousekLP_BFS_positiveIndices

import Mathlib
import Definitions.Def_MatousekLP_BFS_EquationalForm
import Definitions.Def_ORCore_L0_posSupport

open Matrix

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.BFS.positiveIndices x = ORCore.posSupport x :=
  rfl
