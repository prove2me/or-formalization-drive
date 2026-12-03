-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.PhaseCut_Stable_vnorm

import Mathlib
import Definitions.Def_PhaseCut_Stable_Defs
import Definitions.Def_ORCore_L0_l2Norm

open Matrix
open scoped ComplexOrder

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.PhaseCut.Stable.vnorm v = ORCore.l2Norm v :=
  rfl
