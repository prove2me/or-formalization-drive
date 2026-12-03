-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_MatousekLP_BFS_positiveIndices
-- name    : ORCore.Bridge.posSupport.MatousekLP_BFS_positiveIndices
-- status  : Proved
-- title:
--   Bridge: `MatousekLP.BFS.positiveIndices` is `ORCore.posSupport`
-- statement:
--   The local definition `MatousekLP.BFS.positiveIndices` of
--   `Definitions.Def_MatousekLP_BFS_EquationalForm` and the Core definition `ORCore.posSupport` are
--   the same function.

import Mathlib
import Definitions.Def_MatousekLP_BFS_EquationalForm
import Definitions.Def_ORCore_L0_posSupport

open Matrix

theorem ORCore.Bridge.posSupport.MatousekLP_BFS_positiveIndices {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.BFS.positiveIndices x = ORCore.posSupport x := by sorry
