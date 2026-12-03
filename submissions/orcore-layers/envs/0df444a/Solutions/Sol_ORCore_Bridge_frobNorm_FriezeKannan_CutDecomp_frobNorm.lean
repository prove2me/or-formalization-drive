-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.FriezeKannan_CutDecomp_frobNorm

import Mathlib
import Definitions.Def_FriezeKannan_CutDecomp_Setting
import Definitions.Def_ORCore_L0_frobNorm

theorem solution {R C : Type*} [Fintype R] [Fintype C] [DecidableEq R] [DecidableEq C] (M : Matrix R C ℝ) :
    _root_.FriezeKannan.CutDecomp.frobNorm M = ORCore.frobNorm M :=
  rfl
