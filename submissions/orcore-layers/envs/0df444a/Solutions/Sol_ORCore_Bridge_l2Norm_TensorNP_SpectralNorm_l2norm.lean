-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.TensorNP_SpectralNorm_l2norm

import Mathlib
import Definitions.Def_TensorNP_SpectralNorm_Tensor
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.TensorNP.SpectralNorm.l2norm x = ORCore.l2Norm x :=
  rfl
