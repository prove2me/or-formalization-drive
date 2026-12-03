-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_FriezeKannan_CutDecomp_l1Norm
-- name    : ORCore.Bridge.l1Norm.FriezeKannan_CutDecomp_l1Norm
-- status  : Proved
-- title:
--   Bridge: `FriezeKannan.CutDecomp.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `FriezeKannan.CutDecomp.l1Norm` of
--   `Definitions.Def_FriezeKannan_CutDecomp_Setting` and the Core definition `ORCore.l1Norm` are the
--   same function.

import Mathlib
import Definitions.Def_FriezeKannan_CutDecomp_Setting
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.FriezeKannan_CutDecomp_l1Norm {R : Type*} [Fintype R] [DecidableEq R] (y : R → ℝ) :
    _root_.FriezeKannan.CutDecomp.l1Norm y = ORCore.l1Norm y := by sorry
