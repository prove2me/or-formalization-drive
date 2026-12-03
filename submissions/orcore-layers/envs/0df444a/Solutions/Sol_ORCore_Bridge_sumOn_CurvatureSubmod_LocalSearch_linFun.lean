-- Prove2me | solution 1 for ORCore.Bridge.sumOn.CurvatureSubmod_LocalSearch_linFun

import Mathlib
import Definitions.Def_CurvatureSubmod_LocalSearch_Setting
import Definitions.Def_ORCore_L0_sumOn

theorem solution {X : Type} [Fintype X] [DecidableEq X] (w : X → ℝ) (A : Finset X) :
    _root_.CurvatureSubmod.LocalSearch.linFun w A = ORCore.sumOn w A :=
  rfl
