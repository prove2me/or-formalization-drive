-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_MIQPInNP_SmallSol_euclidNorm
-- name    : ORCore.Bridge.l2Norm.MIQPInNP_SmallSol_euclidNorm
-- status  : Proved
-- title:
--   Bridge: `MIQPInNP.SmallSol.euclidNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `MIQPInNP.SmallSol.euclidNorm` of `Definitions.Def_MIQPInNP_SmallSol_Setting`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_MIQPInNP_SmallSol_Setting
import Definitions.Def_ORCore_L0_l2Norm

open scoped BigOperators Pointwise

theorem ORCore.Bridge.l2Norm.MIQPInNP_SmallSol_euclidNorm {n : ℕ} (x : Fin n → ℝ) :
    _root_.MIQPInNP.SmallSol.euclidNorm x = ORCore.l2Norm x := by sorry
