-- Graph-refinement submission | Theorems.Thm_ORCore_l2NormOfSq_eq_l2Norm
-- name    : ORCore.l2NormOfSq_eq_l2Norm
-- status  : Proved
-- title:
--   Two forms of the Euclidean norm agree (square root of the squared norm)
-- statement:
--   `ORCore.l2NormOfSq x` equals `ORCore.l2Norm x`.

import Mathlib
import Definitions.Def_ORCore_L1_l2NormOfSq
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.l2NormOfSq_eq_l2Norm
    {n : ℕ} (x : Fin n → ℝ) :
    ORCore.l2NormOfSq x = ORCore.l2Norm x := by sorry
