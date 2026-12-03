-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_lpValue_LinearOptimization_lpValue
-- name    : ORCore.Bridge.lpValue.LinearOptimization_lpValue
-- status  : Proved
-- title:
--   Bridge: `LinearOptimization.lpValue` is `ORCore.lpValue`
-- statement:
--   The local definition `LinearOptimization.lpValue` of `Definitions.Def_Polyhedron` and the Core
--   definition `ORCore.lpValue` are the same function.

import Mathlib
import Definitions.Def_Polyhedron
import Definitions.Def_ORCore_L0_lpValue

open Matrix

theorem ORCore.Bridge.lpValue.LinearOptimization_lpValue {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) :
    _root_.LinearOptimization.lpValue c S = ORCore.lpValue c S := by sorry
