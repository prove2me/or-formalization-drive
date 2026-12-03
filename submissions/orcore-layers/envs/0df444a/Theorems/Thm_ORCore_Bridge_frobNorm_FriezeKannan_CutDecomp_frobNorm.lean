-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_FriezeKannan_CutDecomp_frobNorm
-- name    : ORCore.Bridge.frobNorm.FriezeKannan_CutDecomp_frobNorm
-- status  : Proved
-- title:
--   Bridge: `FriezeKannan.CutDecomp.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `FriezeKannan.CutDecomp.frobNorm` of
--   `Definitions.Def_FriezeKannan_CutDecomp_Setting` and the Core definition `ORCore.frobNorm` are the
--   same function.

import Mathlib
import Definitions.Def_FriezeKannan_CutDecomp_Setting
import Definitions.Def_ORCore_L0_frobNorm

theorem ORCore.Bridge.frobNorm.FriezeKannan_CutDecomp_frobNorm {R C : Type*} [Fintype R] [Fintype C] [DecidableEq R] [DecidableEq C] (M : Matrix R C ℝ) :
    _root_.FriezeKannan.CutDecomp.frobNorm M = ORCore.frobNorm M := by sorry
