-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.VanderbeiLP_SelfDual_euclidNorm

import Mathlib
import Definitions.Def_VanderbeiLP_SelfDual_HomogeneousSelfDual
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.VanderbeiLP.SelfDual.euclidNorm v = ORCore.l2Norm v :=
  rfl
