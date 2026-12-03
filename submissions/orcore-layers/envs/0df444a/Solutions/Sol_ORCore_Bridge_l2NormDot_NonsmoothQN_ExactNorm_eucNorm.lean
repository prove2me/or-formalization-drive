-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.NonsmoothQN_ExactNorm_eucNorm

import Mathlib
import Definitions.Def_NonsmoothQN_ExactNorm_Basic
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix Filter Topology

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.NonsmoothQN.ExactNorm.eucNorm x = ORCore.l2NormDot x :=
  rfl
