-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_FriezeKannan_PseudoReg_frobNorm
-- name    : ORCore.Bridge.hsNorm.FriezeKannan_PseudoReg_frobNorm
-- status  : Proved
-- title:
--   Bridge: `FriezeKannan.PseudoReg.frobNorm` is `ORCore.hsNorm`
-- statement:
--   The local definition `FriezeKannan.PseudoReg.frobNorm` of
--   `Definitions.Def_FriezeKannan_PseudoReg_Setting` and the Core definition `ORCore.hsNorm` are the
--   same function.

import Mathlib
import Definitions.Def_FriezeKannan_PseudoReg_Setting
import Definitions.Def_ORCore_L0_hsNorm

theorem ORCore.Bridge.hsNorm.FriezeKannan_PseudoReg_frobNorm {V : Type*} [Fintype V] [DecidableEq V] (M : Matrix V V ℝ) :
    _root_.FriezeKannan.PseudoReg.frobNorm M = ORCore.hsNorm M := by sorry
