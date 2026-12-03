-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.ChenWhitt93_Reflection_l1

import Mathlib
import Definitions.Def_ChenWhitt93_Reflection_Basic
import Definitions.Def_ORCore_L0_l1Norm

open Filter Topology

theorem solution {n : ℕ} (c : Fin n → ℝ) :
    _root_.ChenWhitt93.Reflection.l1 c = ORCore.l1Norm c :=
  rfl
