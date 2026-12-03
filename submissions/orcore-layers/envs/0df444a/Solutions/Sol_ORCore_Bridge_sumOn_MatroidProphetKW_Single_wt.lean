-- Prove2me | solution 1 for ORCore.Bridge.sumOn.MatroidProphetKW_Single_wt

import Mathlib
import Definitions.Def_MatroidProphetKW_Single_Setting
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem solution {α : Type*} [Fintype α] [DecidableEq α] (w : α → ℝ) (A : Finset α) :
    _root_.MatroidProphetKW.Single.wt w A = ORCore.sumOn w A :=
  rfl
