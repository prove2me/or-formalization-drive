-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.FriezeKannan_PseudoReg_frobNorm

import Mathlib
import Definitions.Def_FriezeKannan_PseudoReg_Setting
import Definitions.Def_ORCore_L0_hsNorm

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (M : Matrix V V ℝ) :
    _root_.FriezeKannan.PseudoReg.frobNorm M = ORCore.hsNorm M :=
  rfl
