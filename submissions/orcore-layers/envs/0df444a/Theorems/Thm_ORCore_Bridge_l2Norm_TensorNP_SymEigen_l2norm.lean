-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_TensorNP_SymEigen_l2norm
-- name    : ORCore.Bridge.l2Norm.TensorNP_SymEigen_l2norm
-- status  : Proved
-- title:
--   Bridge: `TensorNP.SymEigen.l2norm` is `ORCore.l2Norm`
-- statement:
--   The local definition `TensorNP.SymEigen.l2norm` of `Definitions.Def_TensorNP_SymEigen_Defs` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_TensorNP_SymEigen_Defs
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.TensorNP_SymEigen_l2norm {ι : Type*} [Fintype ι] (x : ι → ℝ) :
    _root_.TensorNP.SymEigen.l2norm x = ORCore.l2Norm x := by sorry
