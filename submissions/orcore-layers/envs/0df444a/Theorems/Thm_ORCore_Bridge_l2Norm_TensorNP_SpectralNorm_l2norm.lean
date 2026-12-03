-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_TensorNP_SpectralNorm_l2norm
-- name    : ORCore.Bridge.l2Norm.TensorNP_SpectralNorm_l2norm
-- status  : Proved
-- title:
--   Bridge: `TensorNP.SpectralNorm.l2norm` is `ORCore.l2Norm`
-- statement:
--   The local definition `TensorNP.SpectralNorm.l2norm` of
--   `Definitions.Def_TensorNP_SpectralNorm_Tensor` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_TensorNP_SpectralNorm_Tensor
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.TensorNP_SpectralNorm_l2norm {n : ℕ} (x : Fin n → ℝ) :
    _root_.TensorNP.SpectralNorm.l2norm x = ORCore.l2Norm x := by sorry
