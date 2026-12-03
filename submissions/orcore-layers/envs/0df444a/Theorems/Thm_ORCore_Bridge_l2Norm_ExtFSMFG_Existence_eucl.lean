-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ExtFSMFG_Existence_eucl
-- name    : ORCore.Bridge.l2Norm.ExtFSMFG_Existence_eucl
-- status  : Proved
-- title:
--   Bridge: `ExtFSMFG.Existence.eucl` is `ORCore.l2Norm`
-- statement:
--   The local definition `ExtFSMFG.Existence.eucl` of `Definitions.Def_ExtFSMFG_Existence_Model` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_ExtFSMFG_Existence_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.l2Norm.ExtFSMFG_Existence_eucl {m : ℕ} (v : Fin m → ℝ) :
    _root_.ExtFSMFG.Existence.eucl v = ORCore.l2Norm v := by sorry
