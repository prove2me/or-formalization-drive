-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.FriezeKannan_CutDecomp_l1Norm

import Mathlib
import Definitions.Def_FriezeKannan_CutDecomp_Setting
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {R : Type*} [Fintype R] [DecidableEq R] (y : R → ℝ) :
    _root_.FriezeKannan.CutDecomp.l1Norm y = ORCore.l1Norm y :=
  rfl
