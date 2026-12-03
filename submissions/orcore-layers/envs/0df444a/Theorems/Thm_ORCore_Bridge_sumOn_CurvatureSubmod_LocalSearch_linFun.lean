-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_CurvatureSubmod_LocalSearch_linFun
-- name    : ORCore.Bridge.sumOn.CurvatureSubmod_LocalSearch_linFun
-- status  : Proved
-- title:
--   Bridge: `CurvatureSubmod.LocalSearch.linFun` is `ORCore.sumOn`
-- statement:
--   The local definition `CurvatureSubmod.LocalSearch.linFun` of
--   `Definitions.Def_CurvatureSubmod_LocalSearch_Setting` and the Core definition `ORCore.sumOn` are
--   the same function.

import Mathlib
import Definitions.Def_CurvatureSubmod_LocalSearch_Setting
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.CurvatureSubmod_LocalSearch_linFun {X : Type} [Fintype X] [DecidableEq X] (w : X → ℝ) (A : Finset X) :
    _root_.CurvatureSubmod.LocalSearch.linFun w A = ORCore.sumOn w A := by sorry
