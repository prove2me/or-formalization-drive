-- Prove2me | solution 1 for ORCore.Bridge.IsRowStochastic.AccelVI_MVC_IsPolicy

import Mathlib
import Definitions.Def_AccelVI_MVC_Setting
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem solution {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] (pol : S → A → ℝ) :
    _root_.AccelVI.MVC.IsPolicy pol ↔ ORCore.IsRowStochastic pol :=
  Iff.rfl
